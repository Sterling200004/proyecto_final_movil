import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> opciones = [
    {"titulo": "Mapa de Áreas Protegidas", "ruta": "/mapa"},
    {"titulo": "Medidas Ambientales", "ruta": "/medidas"},
    {"titulo": "Equipo del Ministerio", "ruta": "/equipo"},
    {"titulo": "Voluntariado", "ruta": "/voluntariado"},
    {"titulo": "Acerca de", "ruta": "/acerca"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Medio Ambiente")),
      body: ListView.builder(
        itemCount: opciones.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(opciones[index]["titulo"]),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () => Navigator.pushNamed(context, opciones[index]["ruta"]),
          );
        },
      ),
    );
  }
}
