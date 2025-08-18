import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "https://adamix.net/medioambiente";

  // Método genérico GET
  static Future<List<dynamic>> _getList(String endpoint) async {
    final uri = Uri.parse("$baseUrl/$endpoint");
    try {
      final res = await http.get(uri);
      if (res.statusCode == 200) {
        return jsonDecode(res.body);
      } else {
        print("Error ${res.statusCode} en GET $endpoint");
        return [];
      }
    } catch (e) {
      print("Error de red en GET $endpoint: $e");
      return [];
    }
  }

  // Método genérico POST
  static Future<Map<String, dynamic>> _postMap(
      String endpoint, Map<String, String> body) async {
    final uri = Uri.parse("$baseUrl/$endpoint");
    try {
      final res = await http.post(
        uri,
        headers: {"Content-Type": "application/x-www-form-urlencoded"},
        body: body,
      );
      if (res.statusCode == 200 || res.statusCode == 201) {
        return jsonDecode(res.body);
      } else {
        print("Error ${res.statusCode} en POST $endpoint: ${res.body}");
        return {"exito": false, "mensaje": res.body};
      }
    } catch (e) {
      print("Error de red en POST $endpoint: $e");
      return {"exito": false, "mensaje": "Error de conexión"};
    }
  }

  // GET
  static Future<List<dynamic>> getAreasProtegidas() =>
      _getList("areas_protegidas");

  static Future<List<dynamic>> getMedidas() => _getList("medidas");

  static Future<List<dynamic>> getEquipo() => _getList("equipo");

  // POST - Registro de voluntario (ahora incluye apellido)
  static Future<Map<String, dynamic>> registrarVoluntario(
      String cedula,
      String nombre,
      String correo,
      String clave,
      String telefono, {
        required String apellido,
      }) =>
      _postMap("voluntarios", {
        "cedula": cedula,
        "nombre": nombre,
        "apellido": apellido,
        "correo": correo,
        "password": clave,
        "telefono": telefono,
      });
}
