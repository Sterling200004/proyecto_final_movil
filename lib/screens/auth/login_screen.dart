import 'package:flutter/material.dart';
import 'package:proyecto_final_movil/services/auth_service.dart';
import 'recover_password_screen.dart'; // Asegúrate de importar la pantalla de recuperación

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _correoCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();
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

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    final res = await AuthService.login(
      _correoCtrl.text.trim(),
      _passwordCtrl.text.trim(),
    );
    setState(() => _loading = false);
    if (res["exito"] == true) {
      _showMessage("Login exitoso", success: true);
      Navigator.pushReplacementNamed(context, "/home");
    } else {
      _showMessage(res["mensaje"] ?? "Error al iniciar sesión");
    }
  }

  Future<void> _goToRecoverPassword() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => RecoverPasswordScreen()),
    );

    if (result == "contraseña_cambiada") {
      _showMessage(
        "¡Contraseña cambiada con éxito! Ahora puedes iniciar sesión.",
        success: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                  "Inicia sesión",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.green[800],
                  ),
                ),
                SizedBox(height: 30),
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
                SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _loading ? null : _login,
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
                            "Iniciar sesión",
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
                    Text("¿No tienes cuenta? "),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, "/register"),
                      child: Text(
                        "Regístrate",
                        style: TextStyle(
                          color: Colors.green[700],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                GestureDetector(
                  onTap: _goToRecoverPassword,
                  child: Text(
                    "¿Olvidaste tu contraseña?",
                    style: TextStyle(
                      color: Colors.green[700],
                      fontWeight: FontWeight.bold,
                    ),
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
