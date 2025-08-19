import 'package:flutter/material.dart';

class NoticiaDetalleScreen extends StatelessWidget {
  final Map<String, dynamic> noticia;

  NoticiaDetalleScreen({required this.noticia});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Detalle de Noticia",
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
              // Imagen de la noticia
              Container(
                height: 250,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image:
                      noticia["imagen"] != null &&
                          noticia["imagen"].toString().isNotEmpty
                      ? DecorationImage(
                          image: NetworkImage(noticia["imagen"]),
                          fit: BoxFit.cover,
                          onError: (exception, stackTrace) {
                            // Si hay error, mostrar imagen por defecto
                          },
                        )
                      : DecorationImage(
                          image: AssetImage("assets/noticias.jpg"),
                          fit: BoxFit.cover,
                        ),
                ),
              ),

              SizedBox(height: 20),

              // Fecha
              Text(
                noticia["fecha"] != null ? _formatDate(noticia["fecha"]) : "",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.green[600],
                  fontWeight: FontWeight.w500,
                ),
              ),

              SizedBox(height: 8),

              // Título
              Text(
                noticia["titulo"] ?? "Sin título",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.green[800],
                  height: 1.2,
                ),
              ),

              SizedBox(height: 20),

              // Contenido
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    noticia["contenido"] ??
                        noticia["resumen"] ??
                        "No hay contenido disponible.",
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

              // Botones de acción
              Row(
                children: [
                  Expanded(
                    child: Material(
                      color: Colors.green[50],
                      borderRadius: BorderRadius.circular(12),
                      child: InkWell(
                        onTap: () {
                          // Acción de compartir
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.share,
                                size: 20,
                                color: Colors.green[700],
                              ),
                              SizedBox(width: 8),
                              Text(
                                "Compartir",
                                style: TextStyle(
                                  color: Colors.green[700],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Material(
                      color: Colors.green[700],
                      borderRadius: BorderRadius.circular(12),
                      child: InkWell(
                        onTap: () {
                          // Acción de guardar
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.bookmark_border,
                                size: 20,
                                color: Colors.white,
                              ),
                              SizedBox(width: 8),
                              Text(
                                "Guardar",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      final now = DateTime.now();
      final difference = now.difference(date);

      if (difference.inDays == 0) {
        return "Hoy";
      } else if (difference.inDays == 1) {
        return "Ayer";
      } else if (difference.inDays < 7) {
        return "Hace ${difference.inDays} días";
      } else {
        return "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}";
      }
    } catch (e) {
      return dateString;
    }
  }
}
