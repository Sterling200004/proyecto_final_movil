import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String baseUrl = "https://adamix.net/medioambiente/auth";

  static Future<Map<String, dynamic>> login(
    String correo,
    String password,
  ) async {
    final uri = Uri.parse("$baseUrl/login");
    try {
      final res = await http.post(
        uri,
        headers: {"Content-Type": "application/x-www-form-urlencoded"},
        body: {"correo": correo, "password": password},
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);

        // Guardar token y usuario
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("token", data["token"]);
        await prefs.setString("usuario", jsonEncode(data["usuario"]));

        return {"exito": true, "data": data};
      } else {
        return {"exito": false, "mensaje": res.body};
      }
    } catch (e) {
      return {"exito": false, "mensaje": "Error de conexión"};
    }
  }

  static Future<Map<String, dynamic>> register(Map<String, String> body) async {
    final uri = Uri.parse("$baseUrl/register");
    try {
      final res = await http.post(
        uri,
        headers: {"Content-Type": "application/x-www-form-urlencoded"},
        body: body,
      );

      if (res.statusCode == 201) {
        final data = jsonDecode(res.body);

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("token", data["token"]);
        await prefs.setString("usuario", jsonEncode(data["usuario"]));

        return {"exito": true, "data": data};
      } else {
        return {"exito": false, "mensaje": res.body};
      }
    } catch (e) {
      return {"exito": false, "mensaje": "Error de conexión"};
    }
  }

  static Future<Map<String, dynamic>> recoverPassword(String correo) async {
    final uri = Uri.parse("$baseUrl/recover");
    try {
      final res = await http.post(
        uri,
        headers: {"Content-Type": "application/x-www-form-urlencoded"},
        body: {"correo": correo},
      );

      if (res.statusCode == 200) {
        return {"exito": true, "data": jsonDecode(res.body)};
      } else {
        return {"exito": false, "mensaje": res.body};
      }
    } catch (e) {
      return {"exito": false, "mensaje": "Error de conexión"};
    }
  }

  static Future<Map<String, dynamic>> resetPassword(
    String correo,
    String codigo,
    String nuevaPassword,
  ) async {
    final uri = Uri.parse("$baseUrl/reset");
    try {
      final res = await http.post(
        uri,
        headers: {"Content-Type": "application/x-www-form-urlencoded"},
        body: {
          "correo": correo,
          "codigo": codigo,
          "nueva_password": nuevaPassword,
        },
      );

      if (res.statusCode == 200) {
        return {"exito": true};
      } else {
        return {"exito": false, "mensaje": res.body};
      }
    } catch (e) {
      return {"exito": false, "mensaje": "Error de conexión"};
    }
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("token");
    await prefs.remove("usuario");
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("token");
  }

  static Future<Map<String, dynamic>?> getUsuario() async {
    final prefs = await SharedPreferences.getInstance();
    final userStr = prefs.getString("usuario");
    if (userStr != null) {
      return jsonDecode(userStr);
    }
    return null;
  }

  static Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null;
  }
}
