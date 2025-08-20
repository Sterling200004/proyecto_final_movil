import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:proyecto_final_movil/services/auth_service.dart';

class ApiService {
  static const String baseUrl = "https://adamix.net/medioambiente";

  // Método genérico GET que devuelve lista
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

  // Método genérico GET que devuelve un mapa (detalle)
  static Future<Map<String, dynamic>?> _getMap(String endpoint) async {
    final uri = Uri.parse("$baseUrl/$endpoint");
    try {
      final res = await http.get(uri);
      if (res.statusCode == 200) {
        return jsonDecode(res.body);
      } else {
        print("Error ${res.statusCode} en GET $endpoint");
        return null;
      }
    } catch (e) {
      print("Error de red en GET $endpoint: $e");
      return null;
    }
  }

  // Método genérico POST
  static Future<Map<String, dynamic>> _postMap(
    String endpoint,
    Map<String, String> body,
  ) async {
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

  static Future<Map<String, String>> _getAuthHeaders() async {
    final token = await AuthService.getToken();
    return {
      "Content-Type": "application/x-www-form-urlencoded",
      if (token != null) "Authorization": "Bearer $token",
    };
  }

  // ============================
  // ENDPOINTS
  // ============================

  // Áreas protegidas
  // Áreas protegidas (todas)
  static Future<List<dynamic>> getAreasProtegidas() =>
      _getList("areas_protegidas");

  // Áreas protegidas con filtros
  static Future<List<dynamic>> getAreasProtegidasFiltro({
    String? tipo,
    String? busqueda,
  }) {
    String endpoint = "areas_protegidas";
    List<String> params = [];

    if (tipo != null && tipo.isNotEmpty) params.add("tipo=$tipo");
    if (busqueda != null && busqueda.isNotEmpty)
      params.add("busqueda=$busqueda");

    if (params.isNotEmpty) {
      endpoint += "?${params.join("&")}";
    }

    return _getList(endpoint);
  }

  // Servicios
  static Future<List<dynamic>> getServicios() => _getList("servicios");

  static Future<Map<String, dynamic>?> getServicioDetalle(String id) =>
      _getMap("servicios/$id");

  // Noticias
  static Future<List<dynamic>> getNoticias() => _getList("noticias");

  // Videos (con categoría opcional)
  static Future<List<dynamic>> getVideos({String? categoria}) {
    String endpoint = "videos";
    if (categoria != null && categoria.isNotEmpty) {
      endpoint += "?categoria=$categoria";
    }
    return _getList(endpoint);
  }

  // Otros (ya existentes en tu código)
  static Future<List<dynamic>> getMedidas() => _getList("medidas");

  static Future<List<dynamic>> getEquipo() => _getList("equipo");

  // Registro de voluntario
  static Future<Map<String, dynamic>> registrarVoluntario(
    String cedula,
    String nombre,
    String correo,
    String clave,
    String telefono, {
    required String apellido,
  }) => _postMap("voluntarios", {
    "cedula": cedula,
    "nombre": nombre,
    "apellido": apellido,
    "correo": correo,
    "password": clave,
    "telefono": telefono,
  });

  // Normativas
  static Future<List<dynamic>> getNormativas({
    String? tipo,
    String? busqueda,
  }) async {
    String endpoint = "normativas";
    List<String> params = [];

    if (tipo != null && tipo.isNotEmpty) params.add("tipo=$tipo");
    if (busqueda != null && busqueda.isNotEmpty)
      params.add("busqueda=$busqueda");

    if (params.isNotEmpty) {
      endpoint += "?${params.join("&")}";
    }

    final uri = Uri.parse("$baseUrl/$endpoint");
    try {
      final headers = await _getAuthHeaders();
      final res = await http.get(uri, headers: headers);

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

  // Reportes del usuario
  static Future<List<dynamic>> getReportesUsuario() async {
    final uri = Uri.parse("$baseUrl/reportes");
    try {
      final headers = await _getAuthHeaders();
      final res = await http.get(uri, headers: headers);

      if (res.statusCode == 200) {
        return jsonDecode(res.body);
      } else {
        print("Error ${res.statusCode} en GET reportes");
        return [];
      }
    } catch (e) {
      print("Error de red en GET reportes: $e");
      return [];
    }
  }

  // Detalle de reporte
  static Future<Map<String, dynamic>?> getDetalleReporte(String id) async {
    final uri = Uri.parse("$baseUrl/reportes/$id");
    try {
      final headers = await _getAuthHeaders();
      final res = await http.get(uri, headers: headers);

      if (res.statusCode == 200) {
        return jsonDecode(res.body);
      } else {
        print("Error ${res.statusCode} en GET reportes/$id");
        return null;
      }
    } catch (e) {
      print("Error de red en GET reportes/$id: $e");
      return null;
    }
  }

  // Crear reporte
  static Future<Map<String, dynamic>> crearReporte({
    required String titulo,
    required String descripcion,
    required String foto,
    required double latitud,
    required double longitud,
  }) async {
    final uri = Uri.parse("$baseUrl/reportes");
    try {
      final headers = await _getAuthHeaders();
      final res = await http.post(
        uri,
        headers: headers,
        body: {
          "titulo": titulo,
          "descripcion": descripcion,
          "foto": foto,
          "latitud": latitud.toString(),
          "longitud": longitud.toString(),
        },
      );

      if (res.statusCode == 201) {
        return {"exito": true};
      } else {
        print("Error ${res.statusCode} en POST reportes: ${res.body}");
        return {"exito": false, "mensaje": "Error al crear reporte"};
      }
    } catch (e) {
      print("Error de red en POST reportes: $e");
      return {"exito": false, "mensaje": "Error de conexión"};
    }
  }
}
