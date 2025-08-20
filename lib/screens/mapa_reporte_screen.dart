import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:proyecto_final_movil/services/api_service.dart';
import 'package:webview_flutter/webview_flutter.dart';

class MapaReporteScreen extends StatefulWidget {
  @override
  _MapaReporteScreenState createState() => _MapaReporteScreenState();
}

class _MapaReporteScreenState extends State<MapaReporteScreen> {
  List<dynamic> _reportes = [];
  bool _isLoading = true;
  late WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _loadReportes();
  }

  Future<void> _loadReportes() async {
    final reportes = await ApiService.getReportesUsuario();
    setState(() {
      _reportes = reportes;
      _isLoading = false;
    });
    if (reportes.isNotEmpty) {
      _controller.loadHtmlString(_htmlMapa(_reportes));
    }
  }

  void mostrarDetalles(String titulo, String estado, double lat, double lng) {
    showModalBottomSheet(
      context: context,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titulo,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('Estado: $estado'),
            Text(
              'Lat: ${lat.toStringAsFixed(4)}, Lon: ${lng.toStringAsFixed(4)}',
            ),
          ],
        ),
      ),
    );
  }

  String _getColorHex(String estado) {
    switch (estado) {
      case 'pendiente':
        return '#FFA500'; // naranja
      case 'en_proceso':
        return '#0000FF'; // azul
      case 'resuelto':
        return '#008000'; // verde
      default:
        return '#808080'; // gris
    }
  }

  String _htmlMapa(List<dynamic> reportes) {
    final data = reportes
        .map(
          (r) => {
            'titulo': r['titulo'] ?? 'Sin título',
            'estado': r['estado'] ?? 'N/A',
            'lat': r['latitud'] ?? 0.0,
            'lng': r['longitud'] ?? 0.0,
            'color': _getColorHex(r['estado'] ?? ''),
          },
        )
        .toList();
    final jsonData = jsonEncode(data);

    return '''
<!DOCTYPE html>
<html>
<head>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css"/>
<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
<style>html, body {height:100%;margin:0;padding:0;} #map {height:100%;}</style>
</head>
<body>
<div id="map"></div>
<script>
var map = L.map('map').setView([18.5, -69.9], 7);
L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {maxZoom:19}).addTo(map);

var reportes = $jsonData;

reportes.forEach(function(reporte){
  var icon = L.icon({
    iconUrl: 'https://chart.googleapis.com/chart?chst=d_map_pin_letter&chld=%E2%80%A2|' + reporte.color.substring(1),
    iconSize: [21, 34],
    iconAnchor: [10, 34],
  });

  var marker = L.marker([reporte.lat, reporte.lng], {icon: icon}).addTo(map);
  marker.on('click', function(){
    FlutterChannel.postMessage(JSON.stringify(reporte));
  });
});
</script>
</body>
</html>
''';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Mapa de Reportes",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.green[700],
        elevation: 4,
        centerTitle: true,
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _reportes.isEmpty
          ? Center(child: Text('No tienes reportes para mostrar en el mapa'))
          : WebViewWidget(
              controller: (_controller = WebViewController()
                ..setJavaScriptMode(JavaScriptMode.unrestricted)
                ..addJavaScriptChannel(
                  'FlutterChannel',
                  onMessageReceived: (msg) {
                    final data = jsonDecode(msg.message);
                    mostrarDetalles(
                      data['titulo'],
                      data['estado'],
                      data['lat'],
                      data['lng'],
                    );
                  },
                )
                ..loadHtmlString(_htmlMapa(_reportes))),
            ),
    );
  }
}
