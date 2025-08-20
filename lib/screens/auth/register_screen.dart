import 'package:flutter/material.dart';
import 'package:proyecto_final_movil/services/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _cedulaCtrl = TextEditingController();
  final TextEditingController _nombreCtrl = TextEditingController();
  final TextEditingController _apellidoCtrl = TextEditingController();
  final TextEditingController _correoCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();
  final TextEditingController _confirmCtrl = TextEditingController();
  final TextEditingController _telefonoCtrl = TextEditingController();
  final TextEditingController _matriculaCtrl = TextEditingController();

  bool _loading = false;

  void _showMessage(String message, {bool success = false}) {
    final color = success ? Colors.green : Colors.red;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: Duration(seconds: 3),
      ),
    );
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    final res = await AuthService.register({
      "cedula": _cedulaCtrl.text.trim(),
      "nombre": _nombreCtrl.text.trim(),
      "apellido": _apellidoCtrl.text.trim(),
      "correo": _correoCtrl.text.trim(),
      "password": _passwordCtrl.text.trim(),
      "telefono": _telefonoCtrl.text.trim(),
      "matricula": _matriculaCtrl.text.trim(),
    });

    setState(() => _loading = false);

    if (res["exito"] == true) {
      _showMessage("Registro exitoso", success: true);
      Navigator.pop(context); // vuelve al login
    } else {
      _showMessage(res["mensaje"]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Registrarse"),
        backgroundColor: Colors.green[700],
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Icon(Icons.eco, size: 80, color: Colors.green[700]),
                SizedBox(height: 20),
                Text(
                  "Crea tu cuenta",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.green[800],
                  ),
                ),
                SizedBox(height: 20),

                // 🔹 Cédula
                TextFormField(
                  controller: _cedulaCtrl,
                  decoration: InputDecoration(
                    labelText: "Cédula",
                    prefixIcon: Icon(Icons.badge),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) => value == null || value.isEmpty
                      ? "Ingrese su cédula"
                      : null,
                ),
                SizedBox(height: 16),

                // 🔹 Nombre
                TextFormField(
                  controller: _nombreCtrl,
                  decoration: InputDecoration(
                    labelText: "Nombre",
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) => value == null || value.isEmpty
                      ? "Ingrese su nombre"
                      : null,
                ),
                SizedBox(height: 16),

                // 🔹 Apellido
                TextFormField(
                  controller: _apellidoCtrl,
                  decoration: InputDecoration(
                    labelText: "Apellido",
                    prefixIcon: Icon(Icons.person_outline),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) => value == null || value.isEmpty
                      ? "Ingrese su apellido"
                      : null,
                ),
                SizedBox(height: 16),

                // 🔹 Correo
                TextFormField(
                  controller: _correoCtrl,
                  decoration: InputDecoration(
                    labelText: "Correo electrónico",
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty)
                      return "Ingrese su correo";
                    if (!RegExp(
                      r"^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$",
                    ).hasMatch(value))
                      return "Correo inválido";
                    return null;
                  },
                ),
                SizedBox(height: 16),

                // 🔹 Contraseña
                TextFormField(
                  controller: _passwordCtrl,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Contraseña",
                    prefixIcon: Icon(Icons.lock),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) => value == null || value.isEmpty
                      ? "Ingrese su contraseña"
                      : null,
                ),
                SizedBox(height: 16),

                // 🔹 Confirmar contraseña
                TextFormField(
                  controller: _confirmCtrl,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Confirmar contraseña",
                    prefixIcon: Icon(Icons.lock_outline),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty)
                      return "Confirme su contraseña";
                    if (value != _passwordCtrl.text)
                      return "Las contraseñas no coinciden";
                    return null;
                  },
                ),
                SizedBox(height: 16),

                // 🔹 Teléfono
                TextFormField(
                  controller: _telefonoCtrl,
                  decoration: InputDecoration(
                    labelText: "Teléfono",
                    prefixIcon: Icon(Icons.phone),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) => value == null || value.isEmpty
                      ? "Ingrese su teléfono"
                      : null,
                ),
                SizedBox(height: 16),

                // 🔹 Matrícula
                TextFormField(
                  controller: _matriculaCtrl,
                  decoration: InputDecoration(
                    labelText: "Matrícula",
                    prefixIcon: Icon(Icons.confirmation_num),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) => value == null || value.isEmpty
                      ? "Ingrese su matrícula"
                      : null,
                ),
                SizedBox(height: 20),

                // 🔹 Botón registrarse
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _loading ? null : _register,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[700],
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: _loading
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text(
                            "Registrarse",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
                SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("¿Ya tienes cuenta? "),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, "/login"),
                      child: Text(
                        "Inicia sesión",
                        style: TextStyle(
                          color: Colors.green[700],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
