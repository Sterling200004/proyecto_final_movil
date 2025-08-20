import 'package:flutter/material.dart';
import 'package:proyecto_final_movil/services//api_service.dart';

class DetalleReporteScreen extends StatefulWidget {
  final String reporteId;

  const DetalleReporteScreen({required this.reporteId});

  @override
  _DetalleReporteScreenState createState() => _DetalleReporteScreenState();
}

class _DetalleReporteScreenState extends State<DetalleReporteScreen> {
  Map<String, dynamic>? _reporte;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDetalleReporte();
  }

  Future<void> _loadDetalleReporte() async {
    final reporte = await ApiService.getDetalleReporte(widget.reporteId);

    setState(() {
      _reporte = reporte;
      _isLoading = false;
    });
  }

  Color _getEstadoColor(String estado) {
    switch (estado) {
      case 'pendiente':
        return Colors.orange;
      case 'en_proceso':
        return Colors.blue;
      case 'resuelto':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  String _getEstadoText(String estado) {
    switch (estado) {
      case 'pendiente':
        return 'Pendiente';
      case 'en_proceso':
        return 'En proceso';
      case 'resuelto':
        return 'Resuelto';
      default:
        return estado;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Detalle del Reporte',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.green[700],
        elevation: 4,
        centerTitle: true,
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _reporte == null
          ? Center(child: Text('Error al cargar el reporte'))
          : SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header con estado
                  Card(
                    color: _getEstadoColor(
                      _reporte!['estado'],
                    ).withOpacity(0.1),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Icon(
                            Icons.assignment,
                            color: _getEstadoColor(_reporte!['estado']),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Código: ${_reporte!['codigo'] ?? 'N/A'}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Chip(
                                  label: Text(
                                    _getEstadoText(_reporte!['estado']),
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  backgroundColor: _getEstadoColor(
                                    _reporte!['estado'],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  // Información del reporte
                  Text(
                    'Título',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.green[800],
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    _reporte!['titulo'] ?? 'Sin título',
                    style: TextStyle(fontSize: 16),
                  ),

                  SizedBox(height: 20),

                  Text(
                    'Descripción',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.green[800],
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    _reporte!['descripcion'] ?? 'Sin descripción',
                    textAlign: TextAlign.justify,
                  ),

                  SizedBox(height: 20),

                  // Información adicional
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Fecha',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.green[800],
                              ),
                            ),
                            Text(_formatDate(_reporte!['fecha'])),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Ubicación',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.green[800],
                              ),
                            ),
                            Text(
                              'Lat: ${_reporte!['latitud']?.toStringAsFixed(4) ?? 'N/A'}\n'
                              'Lon: ${_reporte!['longitud']?.toStringAsFixed(4) ?? 'N/A'}',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20),

                  // Comentario del ministerio
                  if (_reporte!['comentario_ministerio'] != null) ...[
                    Text(
                      'Comentario del Ministerio',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.green[800],
                      ),
                    ),
                    SizedBox(height: 8),
                    Card(
                      color: Colors.blue[50],
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Text(
                          _reporte!['comentario_ministerio']!,
                          textAlign: TextAlign.justify,
                          style: TextStyle(color: Colors.blue[900]),
                        ),
                      ),
                    ),
                  ],

                  // Imagen si existe
                  if (_reporte!['foto'] != null) ...[
                    SizedBox(height: 20),
                    Text(
                      'Evidencia fotográfica',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.green[800],
                      ),
                    ),
                    SizedBox(height: 8),
                    Image.network(
                      _reporte!['foto']!,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: 200,
                        color: Colors.grey[200],
                        child: Icon(Icons.error, color: Colors.grey[400]),
                      ),
                    ),
                  ],
                ],
              ),
            ),
    );
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
    } catch (e) {
      return dateString;
    }
  }
}
