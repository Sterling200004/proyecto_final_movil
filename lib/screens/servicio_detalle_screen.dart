import 'package:flutter/material.dart';

class ServicioDetalleScreen extends StatelessWidget {
  final Map<String, dynamic> servicio;

  ServicioDetalleScreen({required this.servicio});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          servicio["nombre"] ?? "Detalle del Servicio",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.green[700],
        elevation: 0,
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
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Imagen del servicio
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.green[100],
                  image:
                      servicio["icono"] != null &&
                          servicio["icono"].toString().isNotEmpty
                      ? DecorationImage(
                          image: NetworkImage(servicio["icono"]),
                          fit: BoxFit.cover,
                          onError: (exception, stackTrace) {
                            // Si hay error, mostrar imagen por defecto
                          },
                        )
                      : DecorationImage(
                          image: AssetImage("assets/servicio.png"),
                          fit: BoxFit.cover,
                        ),
                ),
              ),

              SizedBox(height: 24),

              // Título
              Text(
                servicio["nombre"] ?? "Servicio",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.green[800],
                ),
              ),

              SizedBox(height: 16),

              // Descripción
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                    servicio["descripcion"] ?? "No hay descripción disponible.",
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.6,
                      color: Colors.grey[700],
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ),
              ),

              SizedBox(height: 20),

              // Información adicional (si existe)
              if (servicio["categoria"] != null || servicio["contacto"] != null)
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Información Adicional",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.green[700],
                          ),
                        ),
                        SizedBox(height: 12),

                        if (servicio["categoria"] != null)
                          _buildInfoRow("Categoría", servicio["categoria"]),

                        if (servicio["contacto"] != null)
                          _buildInfoRow("Contacto", servicio["contacto"]),

                        if (servicio["horario"] != null)
                          _buildInfoRow("Horario", servicio["horario"]),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 100,
            child: Text(
              "$label:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: Text(value, style: TextStyle(color: Colors.grey[600])),
          ),
        ],
      ),
    );
  }
}
