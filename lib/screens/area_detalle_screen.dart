import 'package:flutter/material.dart';

class AreaDetalleScreen extends StatelessWidget {
  final Map<String, dynamic> area;

  AreaDetalleScreen({required this.area});

  String _obtenerImagenPorDefecto(String? tipo) {
    switch (tipo) {
      case "parque_nacional":
        return "parque_nacional.jpeg";
      case "reserva_cientifica":
        return "reservas.jpg";
      case "monumento_natural":
        return "monumento.jpg";
      case "refugio_vida_silvestre":
        return "refugios.jpg";
      default:
        return "parque_nacional.jpeg";
    }
  }

  @override
  Widget build(BuildContext context) {
    final imagen =
        area["imagen"] != null && area["imagen"].toString().isNotEmpty
        ? area["imagen"]
        : _obtenerImagenPorDefecto(area["tipo"]);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          area["nombre"] ?? "Área Protegida",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
        elevation: 0,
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Imagen principal
              Container(
                height: 250,
                width: double.infinity,
                child: Image.asset(
                  "assets/$imagen",
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[200],
                      child: Icon(
                        Icons.image,
                        size: 60,
                        color: Colors.grey[400],
                      ),
                    );
                  },
                ),
              ),

              // Contenido
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Título
                    Text(
                      area["nombre"] ?? "",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.green[800],
                      ),
                    ),

                    SizedBox(height: 8),

                    // Badge de tipo
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green[100],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        area["tipo"]
                                ?.toString()
                                .replaceAll("_", " ")
                                .toUpperCase() ??
                            "",
                        style: TextStyle(
                          color: Colors.green[800],
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),

                    SizedBox(height: 24),

                    // Información en cards
                    _buildInfoCard(
                      icon: Icons.location_on,
                      title: "Ubicación",
                      value: area["ubicacion"] ?? "No especificada",
                    ),

                    SizedBox(height: 16),

                    _buildInfoCard(
                      icon: Icons.aspect_ratio,
                      title: "Superficie",
                      value: area["superficie"] ?? "No especificada",
                    ),

                    SizedBox(height: 24),

                    // Descripción
                    Text(
                      "Descripción",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green[700],
                      ),
                    ),

                    SizedBox(height: 12),

                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        area["descripcion"] ?? "No hay descripción disponible.",
                        style: TextStyle(
                          fontSize: 16,
                          height: 1.5,
                          color: Colors.grey[700],
                        ),
                        textAlign: TextAlign.justify,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.green[50],
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.green[700]),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
                SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
