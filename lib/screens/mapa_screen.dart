import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class MapaScreen extends StatefulWidget {
  @override
  _MapaScreenState createState() => _MapaScreenState();
}

class _MapaScreenState extends State<MapaScreen> {
  late final WebViewController _controller;

  // Lista completa de parques nacionales y reservas naturales RD
  final List<Map<String, dynamic>> parques = [
    // Parques Nacionales
    {
      "nombre": "Parque Nacional Los Haitises",
      "descripcion":
          "Parque nacional con manglares y cavernas en la región nordeste.",
      "lat": 19.03,
      "lng": -68.87,
    },
    {
      "nombre": "Parque Nacional Jaragua",
      "descripcion":
          "Área protegida de ecosistemas costeros y sabanas en el suroeste.",
      "lat": 17.86,
      "lng": -71.58,
    },
    {
      "nombre": "Parque Nacional Del Este",
      "descripcion":
          "Parque con playas, arrecifes y bosque tropical en el este.",
      "lat": 18.42,
      "lng": -68.47,
    },
    {
      "nombre": "Parque Nacional Sierra de Bahoruco",
      "descripcion": "Área de montañas y bosques en el suroeste de RD.",
      "lat": 18.32,
      "lng": -71.53,
    },
    {
      "nombre": "Parque Nacional Valle Nuevo",
      "descripcion":
          "Área de alta montaña con clima frío y diversidad biológica.",
      "lat": 18.87,
      "lng": -70.65,
    },
    {
      "nombre": "Parque Nacional José Armando Bermúdez",
      "descripcion":
          "Protege parte de la Cordillera Central y su biodiversidad.",
      "lat": 18.93,
      "lng": -70.63,
    },
    {
      "nombre": "Parque Nacional José del Carmen Ramírez",
      "descripcion":
          "Reserva natural ubicada en la región sur de la República Dominicana.",
      "lat": 18.61,
      "lng": -70.87,
    },
    // Reservas Científicas
    {
      "nombre": "Reserva Científica Ébano Verde",
      "descripcion":
          "Bosque nuboso en la Cordillera Central, protegido científicamente.",
      "lat": 19.1,
      "lng": -70.54,
    },
    {
      "nombre": "Reserva Científica Loma Quita Espuela",
      "descripcion":
          "Reserva montañosa cerca de La Vega, protegida por su biodiversidad.",
      "lat": 19.08,
      "lng": -70.45,
    },
    {
      "nombre": "Reserva Científica Valle Nuevo",
      "descripcion":
          "Protege ecosistemas de alta montaña en la Cordillera Central.",
      "lat": 18.88,
      "lng": -70.65,
    },
    {
      "nombre": "Reserva Científica Sierra de Bahoruco",
      "descripcion": "Área protegida por su fauna y flora endémica.",
      "lat": 18.33,
      "lng": -71.53,
    },
    {
      "nombre": "Reserva Científica Pino de Baoruco",
      "descripcion": "Reserva forestal de pinos y especies nativas.",
      "lat": 18.34,
      "lng": -71.54,
    },
    // Otras reservas y zonas protegidas
    {
      "nombre": "Parque Nacional Armando Bermúdez",
      "descripcion": "Reserva de montaña y biodiversidad única.",
      "lat": 18.93,
      "lng": -70.63,
    },
    {
      "nombre": "Parque Nacional Sierra de Neiba",
      "descripcion": "Área de conservación de montañas y ecosistemas variados.",
      "lat": 18.44,
      "lng": -71.63,
    },
    {
      "nombre": "Parque Nacional Monte Cristi",
      "descripcion": "Parque con playas, dunas y biodiversidad costera.",
      "lat": 19.85,
      "lng": -71.67,
    },
    {
      "nombre": "Parque Nacional Armando Bermúdez",
      "descripcion": "Reserva de montaña y biodiversidad única.",
      "lat": 18.93,
      "lng": -70.63,
    },
    {
      "nombre": "Parque Nacional Sierra Martín García",
      "descripcion":
          "Área protegida en la región norte con fauna y flora endémica.",
      "lat": 19.38,
      "lng": -70.82,
    },
  ];

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..addJavaScriptChannel(
        'FlutterChannel',
        onMessageReceived: (msg) {
          final data = jsonDecode(msg.message);
          mostrarDetalles(data['nombre'], data['descripcion']);
        },
      )
      ..loadHtmlString(_htmlMapa(parques));
  }

  void mostrarDetalles(String nombre, String descripcion) {
    showModalBottomSheet(
      context: context,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              nombre,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(descripcion),
          ],
        ),
      ),
    );
  }

  String _htmlMapa(List<Map<String, dynamic>> parques) {
    final parquesJson = jsonEncode(parques);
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

var parques = $parquesJson;

parques.forEach(function(parque){
  var marker = L.marker([parque.lat, parque.lng]).addTo(map);
  marker.bindPopup('<b>' + parque.nombre + '</b><br>' + parque.descripcion);
  marker.on('click', function(){
    FlutterChannel.postMessage(JSON.stringify({nombre: parque.nombre, descripcion: parque.descripcion}));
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
      appBar: AppBar(title: Text("Parques y Reservas Naturales")),
      body: WebViewWidget(controller: _controller),
    );
  }
}
