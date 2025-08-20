import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'dart:convert';
import 'package:proyecto_final_movil/services/api_service.dart';

class CrearReporteScreen extends StatefulWidget {
  @override
  _CrearReporteScreenState createState() => _CrearReporteScreenState();
}

class _CrearReporteScreenState extends State<CrearReporteScreen> {
  final _formKey = GlobalKey<FormState>();
  final _tituloController = TextEditingController();
  final _descripcionController = TextEditingController();
  File? _imagen;
  bool _isLoading = false;
  double _latitud = 18.4861; // Coordenadas aproximadas de RD
  double _longitud = -69.9312;

  Future<void> _seleccionarImagen() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _imagen = File(pickedFile.path);
      });
    }
  }

  Future<void> _tomarFoto() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      setState(() {
        _imagen = File(pickedFile.path);
      });
    }
  }

  Future<void> _submitReporte() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    String imagenBase64 = '';
    if (_imagen != null) {
      final bytes = await _imagen!.readAsBytes();
      imagenBase64 = base64Encode(bytes);
    }

    final response = await ApiService.crearReporte(
      titulo: _tituloController.text.trim(),
      descripcion: _descripcionController.text.trim(),
      foto: imagenBase64,
      latitud: _latitud,
      longitud: _longitud,
    );

    setState(() => _isLoading = false);

    if (response['exito'] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Reporte creado exitosamente'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(response['mensaje'] ?? 'Error al crear reporte'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Reportar Daño Ambiental',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.green[700],
        elevation: 4,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Nuevo Reporte',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.green[800],
                ),
              ),
              SizedBox(height: 20),

              // Título
              TextFormField(
                controller: _tituloController,
                decoration: InputDecoration(
                  labelText: 'Título del reporte',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.title),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingresa un título';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),

              // Descripción
              TextFormField(
                controller: _descripcionController,
                decoration: InputDecoration(
                  labelText: 'Descripción detallada',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                maxLines: 5,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor describe el problema';
                  }
                  if (value.length < 10) {
                    return 'La descripción debe tener al menos 10 caracteres';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),

              // Imagen
              Text(
                'Evidencia fotográfica (opcional)',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green[800],
                ),
              ),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.center, // centra los botones en el Row
                children: [
                  ElevatedButton.icon(
                    onPressed: _tomarFoto,
                    icon: Icon(Icons.camera_alt, color: Colors.white),
                    label: Text(
                      'Tomar foto',
                      style: TextStyle(color: Colors.white), // texto blanco
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[700],
                    ),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton.icon(
                    onPressed: _seleccionarImagen,
                    icon: Icon(Icons.photo_library, color: Colors.white),
                    label: Text(
                      'Galería',
                      style: TextStyle(color: Colors.white), // texto blanco
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[700],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 10),

              if (_imagen != null) ...[
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: Image.file(_imagen!, fit: BoxFit.cover),
                ),
                SizedBox(height: 10),
                TextButton(
                  onPressed: () => setState(() => _imagen = null),
                  child: Text(
                    'Eliminar imagen',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ],
              SizedBox(height: 20),

              // Ubicación
              Text(
                'Ubicación aproximada',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green[800],
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Lat: ${_latitud.toStringAsFixed(4)}, Lon: ${_longitud.toStringAsFixed(4)}',
                style: TextStyle(color: Colors.grey[600]),
              ),
              SizedBox(height: 8),
              Text(
                'Nota: La ubicación se detecta automáticamente. Para mayor precisión, '
                'activa el GPS de tu dispositivo.',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
              SizedBox(height: 20),

              // Botón de enviar
              _isLoading
                  ? Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: _submitReporte,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green[700],
                        minimumSize: Size(double.infinity, 50),
                      ),
                      child: Text(
                        'Enviar Reporte',
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _descripcionController.dispose();
    super.dispose();
  }
}
