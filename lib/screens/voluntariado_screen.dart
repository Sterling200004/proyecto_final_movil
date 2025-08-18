import 'package:flutter/material.dart';
import '../services/api_service.dart';

class VoluntariadoScreen extends StatefulWidget {
  @override
  _VoluntariadoScreenState createState() => _VoluntariadoScreenState();
}

class _VoluntariadoScreenState extends State<VoluntariadoScreen> {
  final cedulaCtrl = TextEditingController();
  final nombreCtrl = TextEditingController();
  final apellidoCtrl = TextEditingController();
  final correoCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final telCtrl = TextEditingController();
  bool isLoading = false;

  void registrar() async {
    if (cedulaCtrl.text.isEmpty ||
        nombreCtrl.text.isEmpty ||
        apellidoCtrl.text.isEmpty ||
        correoCtrl.text.isEmpty ||
        passCtrl.text.isEmpty ||
        telCtrl.text.isEmpty) {
      _mostrarModal("Error", "Todos los campos son obligatorios");
      return;
    }

    setState(() => isLoading = true);

    final resp = await ApiService.registrarVoluntario(
      cedulaCtrl.text,
      nombreCtrl.text,
      correoCtrl.text,
      passCtrl.text,
      telCtrl.text,
      apellido: apellidoCtrl.text,
    );

    if (resp.containsKey("voluntario")) {
      _mostrarModal("¡Éxito!", "Solicitud registrada correctamente.");
      cedulaCtrl.clear();
      nombreCtrl.clear();
      apellidoCtrl.clear();
      correoCtrl.clear();
      passCtrl.clear();
      telCtrl.clear();
    } else {
      _mostrarModal("Error", resp["mensaje"] ?? "Registro fallido");
    }

    setState(() => isLoading = false);
  }

  void _mostrarModal(String titulo, String mensaje) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(titulo),
        content: Text(mensaje),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("Cerrar")),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.grey.withOpacity(0.1),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Voluntariado")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: cedulaCtrl, decoration: _inputDecoration("Cédula")),
            SizedBox(height: 10),
            TextField(controller: nombreCtrl, decoration: _inputDecoration("Nombre")),
            SizedBox(height: 10),
            TextField(controller: apellidoCtrl, decoration: _inputDecoration("Apellido")),
            SizedBox(height: 10),
            TextField(controller: correoCtrl, decoration: _inputDecoration("Correo electrónico")),
            SizedBox(height: 10),
            TextField(controller: passCtrl, decoration: _inputDecoration("Contraseña"), obscureText: true),
            SizedBox(height: 10),
            TextField(controller: telCtrl, decoration: _inputDecoration("Teléfono")),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: registrar,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: Colors.green.withOpacity(0.8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: isLoading
                    ? CircularProgressIndicator(color: Colors.white)
                    : Text("Registrar", style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
