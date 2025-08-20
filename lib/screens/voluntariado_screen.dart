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
  final _formKey = GlobalKey<FormState>();

  void registrar() async {
    if (!_formKey.currentState!.validate()) {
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
      _mostrarModalExito(
        "¡Registro Exitoso!",
        "Tu solicitud de voluntariado ha sido registrada correctamente. Nos pondremos en contacto contigo pronto.",
      );
      _formKey.currentState!.reset();
    } else {
      _mostrarModalError(
        "Error",
        resp["mensaje"] ??
            "Ha ocurrido un error en el registro. Por favor, intenta nuevamente.",
      );
    }

    setState(() => isLoading = false);
  }

  void _mostrarModalExito(String titulo, String mensaje) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 60),
              SizedBox(height: 16),
              Text(
                titulo,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.green[800],
                ),
              ),
              SizedBox(height: 16),
              Text(
                mensaje,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
              SizedBox(height: 24),
              Material(
                borderRadius: BorderRadius.circular(12),
                color: Colors.green[700],
                child: InkWell(
                  onTap: () => Navigator.pop(context),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    child: Text(
                      "¡Entendido!",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _mostrarModalError(String titulo, String mensaje) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.error_outline, color: Colors.red, size: 60),
              SizedBox(height: 16),
              Text(
                titulo,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.red[700],
                ),
              ),
              SizedBox(height: 16),
              Text(
                mensaje,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Material(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey[300],
                    child: InkWell(
                      onTap: () => Navigator.pop(context),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        child: Text(
                          "Cerrar",
                          style: TextStyle(
                            color: Colors.grey[800],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: Colors.green[700]),
      filled: true,
      fillColor: Colors.green[50]!.withOpacity(0.3),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
    );
  }

  String? _validarRequerido(String? value, String campo) {
    if (value == null || value.isEmpty) {
      return 'Por favor ingresa tu $campo';
    }
    return null;
  }

  String? _validarEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Por favor ingresa tu correo electrónico';
    }
    if (!value.contains('@') || !value.contains('.')) {
      return 'Por favor ingresa un correo válido';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Programa de Voluntariado",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.green[700],
        elevation: 4,
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.green[50]!, Colors.white],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.volunteer_activism,
                        size: 60,
                        color: Colors.green[700],
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Únete como Voluntario",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.green[800],
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Forma parte del cambio y contribuye al cuidado del medio ambiente",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[600],
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 32),

                // Formulario
                Text(
                  "Información Personal",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green[700],
                  ),
                ),
                SizedBox(height: 16),

                // Cédula
                TextFormField(
                  controller: cedulaCtrl,
                  decoration: _inputDecoration("Cédula", Icons.badge),
                  validator: (value) => _validarRequerido(value, "cédula"),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 16),

                // Nombre
                TextFormField(
                  controller: nombreCtrl,
                  decoration: _inputDecoration("Nombre", Icons.person),
                  validator: (value) => _validarRequerido(value, "nombre"),
                ),
                SizedBox(height: 16),

                // Apellido
                TextFormField(
                  controller: apellidoCtrl,
                  decoration: _inputDecoration(
                    "Apellido",
                    Icons.person_outline,
                  ),
                  validator: (value) => _validarRequerido(value, "apellido"),
                ),
                SizedBox(height: 16),

                // Correo
                TextFormField(
                  controller: correoCtrl,
                  decoration: _inputDecoration(
                    "Correo electrónico",
                    Icons.email,
                  ),
                  validator: _validarEmail,
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: 16),

                // Contraseña
                TextFormField(
                  controller: passCtrl,
                  decoration: _inputDecoration("Contraseña", Icons.lock),
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingresa una contraseña';
                    }
                    if (value.length < 6) {
                      return 'La contraseña debe tener al menos 6 caracteres';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16),

                // Teléfono
                TextFormField(
                  controller: telCtrl,
                  decoration: _inputDecoration("Teléfono", Icons.phone),
                  validator: (value) => _validarRequerido(value, "teléfono"),
                  keyboardType: TextInputType.phone,
                ),
                SizedBox(height: 32),

                // Botón de registro
                Material(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.green[700],
                  elevation: 3,
                  child: InkWell(
                    onTap: isLoading ? null : registrar,
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 18),
                      child: Center(
                        child: isLoading
                            ? SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.how_to_reg, color: Colors.white),
                                  SizedBox(width: 8),
                                  Text(
                                    "Registrarme como Voluntario",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // Información adicional
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.green[700]),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          "Después de registrar tu solicitud, nuestro equipo se pondrá en contacto contigo para los próximos pasos.",
                          style: TextStyle(
                            color: Colors.green[800],
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
