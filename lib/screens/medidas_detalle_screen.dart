import 'package:flutter/material.dart';

class MedidasDetalleScreen extends StatelessWidget {
  final Map<String, dynamic> medida;

  const MedidasDetalleScreen({required this.medida});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          medida["titulo"] ?? "Detalle de la Medida",
          style: TextStyle(color: Colors.white),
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
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icono principal
              Center(
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      medida["icono"] ?? "🌎",
                      style: TextStyle(fontSize: 40),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 24),

              // Título
              Center(
                child: Text(
                  medida["titulo"] ?? "Sin título",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.green[800],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              SizedBox(height: 24),

              // Imagen (si existe)
              if (medida["foto"] != null &&
                  medida["foto"].toString().isNotEmpty)
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    medida["foto"],
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 200,
                        width: double.infinity,
                        color: Colors.grey[200],
                        child: Icon(
                          Icons.image,
                          size: 50,
                          color: Colors.grey[400],
                        ),
                      );
                    },
                  ),
                ),

              SizedBox(height: 24),

              // Descripción
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Text(
                  medida["descripcion"] ?? "No hay descripción disponible.",
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.6,
                    color: Colors.grey[700],
                  ),
                  textAlign: TextAlign.justify,
                ),
              ),

              SizedBox(height: 30),

              // Botón de acción (compartir, aplicar medida, etc.)
              Center(
                child: Material(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.green[700],
                  elevation: 3,
                  child: InkWell(
                    onTap: () {
                      // Acción para aplicar la medida
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.thumb_up, color: Colors.white),
                          SizedBox(width: 8),
                          Text(
                            "Aplicar esta medida",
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
            ],
          ),
        ),
      ),
    );
  }
}
