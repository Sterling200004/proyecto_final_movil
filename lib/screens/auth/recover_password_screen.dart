import 'package:flutter/material.dart';
import 'package:proyecto_final_movil/services/auth_service.dart';

class RecoverPasswordScreen extends StatefulWidget {
  @override
  State<RecoverPasswordScreen> createState() => _RecoverPasswordScreenState();
}

class _RecoverPasswordScreenState extends State<RecoverPasswordScreen> {
  final _formKeyEmail = GlobalKey<FormState>();
  final _formKeyNewPass = GlobalKey<FormState>();
  final TextEditingController _correoCtrl = TextEditingController();
  final TextEditingController _codigoCtrl = TextEditingController();
  final TextEditingController _newPassCtrl = TextEditingController();
  final TextEditingController _confirmCtrl = TextEditingController();

  bool _loading = false;
  bool _step2 = false;
  String? _error;
  String? _info;

  Future<void> _sendCode() async {
    if (!_formKeyEmail.currentState!.validate()) return;

    setState(() {
      _loading = true;
      _error = null;
      _info = null;
    });

    final res = await AuthService.recoverPassword(_correoCtrl.text.trim());

    if (res["exito"] == true) {
      final codigo =
          res["data"]["codigo"]; // obtener el código devuelto por la API
      setState(() {
        _step2 = true;
        _info = "Código para pruebas: $codigo"; // mostrarlo en pantalla
        _codigoCtrl.text = codigo; // autocomplete en el campo
      });
    } else {
      setState(() {
        _error = res["mensaje"];
      });
    }
    setState(() {
      _loading = false;
    });
  }

  Future<void> _resetPassword() async {
    if (!_formKeyNewPass.currentState!.validate()) return;

    setState(() {
      _loading = true;
      _error = null;
    });

    final res = await AuthService.resetPassword(
      _correoCtrl.text.trim(),
      _codigoCtrl.text.trim(),
      _newPassCtrl.text.trim(),
    );

    setState(() => _loading = false);

    if (res["exito"] == true) {
      // Enviamos un mensaje al Login al hacer pop
      Navigator.pop(context, "contraseña_cambiada");
    } else {
      setState(() {
        _error = res["mensaje"];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Recuperar Contraseña',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.green[700],
        elevation: 4,
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: _step2 ? _buildStep2() : _buildStep1(),
        ),
      ),
    );
  }

  Widget _buildStep1() {
    return Form(
      key: _formKeyEmail,
      child: Column(
        children: [
          Icon(Icons.lock_reset, size: 80, color: Colors.green[700]),
          SizedBox(height: 20),
          Text(
            "Ingresa tu correo para recuperar la contraseña",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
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
              if (value == null || value.isEmpty) return "Ingrese su correo";
              if (!RegExp(r"^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$").hasMatch(value)) {
                return "Correo inválido";
              }
              return null;
            },
          ),
          SizedBox(height: 20),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(_error!, style: TextStyle(color: Colors.red)),
            ),
          if (_info != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(_info!, style: TextStyle(color: Colors.green[700])),
            ),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _loading ? null : _sendCode,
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
                      "Enviar código",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep2() {
    return Form(
      key: _formKeyNewPass,
      child: Column(
        children: [
          Icon(Icons.lock, size: 80, color: Colors.green[700]),
          SizedBox(height: 20),
          Text(
            "Ingresa tu nueva contraseña y el código recibido",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 30),
          TextFormField(
            controller: _codigoCtrl,
            readOnly: true,
            decoration: InputDecoration(
              labelText: "Código de recuperación",
              prefixIcon: Icon(Icons.confirmation_number),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            validator: (value) =>
                value == null || value.isEmpty ? "Código recibido" : null,
          ),
          SizedBox(height: 16),
          TextFormField(
            controller: _newPassCtrl,
            obscureText: true,
            decoration: InputDecoration(
              labelText: "Nueva contraseña",
              prefixIcon: Icon(Icons.lock),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            validator: (value) => value == null || value.isEmpty
                ? "Ingrese la nueva contraseña"
                : null,
          ),
          SizedBox(height: 16),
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
              if (value != _newPassCtrl.text)
                return "Las contraseñas no coinciden";
              return null;
            },
          ),
          SizedBox(height: 20),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(_error!, style: TextStyle(color: Colors.red)),
            ),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _loading ? null : _resetPassword,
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
                      "Restablecer contraseña",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
