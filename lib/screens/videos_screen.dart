import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'video_detalle_screen.dart';

class VideosScreen extends StatefulWidget {
  @override
  _VideosScreenState createState() => _VideosScreenState();
}

class _VideosScreenState extends State<VideosScreen> {
  String? categoriaSeleccionada;
  late Future<List<dynamic>> _futureVideos;

  final List<Map<String, String>> categorias = [
    {"id": "", "nombre": "Todos"},
    {"id": "reciclaje", "nombre": "♻️ Reciclaje"},
    {"id": "conservacion", "nombre": "🌳 Conservación"},
    {"id": "cambio_climatico", "nombre": "🌡️ Cambio Climático"},
    {"id": "biodiversidad", "nombre": "🐾 Biodiversidad"},
  ];

  @override
  void initState() {
    super.initState();
    _futureVideos = ApiService.getVideos();
  }

  void _cargarVideos(String? categoria) {
    setState(() {
      categoriaSeleccionada = categoria;
      _futureVideos = ApiService.getVideos(
        categoria: categoria != "" ? categoria : null,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Videos Educativos",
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
        child: Column(
          children: [
            // FILTRO DE CATEGORÍAS
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Material(
                elevation: 3,
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: DropdownButtonFormField<String>(
                    value: categoriaSeleccionada ?? "",
                    items: categorias.map((cat) {
                      return DropdownMenuItem(
                        value: cat["id"],
                        child: Text(
                          cat["nombre"]!,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                          ),
                        ),
                      );
                    }).toList(),
                    decoration: InputDecoration(
                      labelText: "Filtrar por categoría",
                      labelStyle: TextStyle(color: Colors.green[700]),
                      border: InputBorder.none,
                      icon: Icon(Icons.filter_list, color: Colors.green[700]),
                    ),
                    dropdownColor: Colors.white,
                    style: TextStyle(color: Colors.grey[800]),
                    onChanged: (value) => _cargarVideos(value),
                  ),
                ),
              ),
            ),

            // LISTADO DE VIDEOS
            Expanded(
              child: FutureBuilder<List<dynamic>>(
                future: _futureVideos,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Colors.green[700]!,
                        ),
                      ),
                    );
                  }

                  if (snapshot.hasError) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 64,
                            color: Colors.grey[400],
                          ),
                          SizedBox(height: 16),
                          Text(
                            "Error al cargar los videos",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.videocam_off,
                            size: 64,
                            color: Colors.grey[400],
                          ),
                          SizedBox(height: 16),
                          Text(
                            "No hay videos disponibles",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  final videos = snapshot.data!;
                  return ListView.builder(
                    padding: EdgeInsets.all(16),
                    itemCount: videos.length,
                    itemBuilder: (context, index) {
                      final video = videos[index];
                      return Container(
                        margin: EdgeInsets.only(bottom: 16),
                        child: Material(
                          borderRadius: BorderRadius.circular(16),
                          color: Colors.white,
                          elevation: 3,
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      VideoDetalleScreen(video: video),
                                ),
                              );
                            },
                            borderRadius: BorderRadius.circular(16),
                            child: Padding(
                              padding: EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  // Miniatura con overlay de play
                                  Stack(
                                    children: [
                                      Container(
                                        width: 120,
                                        height: 90,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          color: Colors.green[100],
                                        ),
                                        child:
                                            video["thumbnail"] != null &&
                                                video["thumbnail"]
                                                    .toString()
                                                    .isNotEmpty
                                            ? ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                child: Image.network(
                                                  video["thumbnail"],
                                                  fit: BoxFit.cover,
                                                  errorBuilder:
                                                      (
                                                        context,
                                                        error,
                                                        stackTrace,
                                                      ) {
                                                        return Icon(
                                                          Icons.videocam,
                                                          size: 40,
                                                          color:
                                                              Colors.green[700],
                                                        );
                                                      },
                                                ),
                                              )
                                            : Icon(
                                                Icons.videocam,
                                                size: 40,
                                                color: Colors.green[700],
                                              ),
                                      ),
                                      Positioned.fill(
                                        child: Center(
                                          child: Container(
                                            padding: EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                              color: Colors.black.withOpacity(
                                                0.5,
                                              ),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(
                                              Icons.play_arrow,
                                              color: Colors.white,
                                              size: 24,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  SizedBox(width: 16),

                                  // Información del video
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          video["titulo"] ?? "Video Educativo",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.green[800],
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(height: 6),
                                        Text(
                                          video["descripcion"] ?? "",
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Colors.grey[600],
                                            height: 1.4,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(height: 6),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.timer,
                                              size: 14,
                                              color: Colors.green[600],
                                            ),
                                            SizedBox(width: 4),
                                            Text(
                                              video["duracion"] ?? "00:00",
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.green[600],
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            SizedBox(width: 16),
                                            Icon(
                                              Icons.category,
                                              size: 14,
                                              color: Colors.green[600],
                                            ),
                                            SizedBox(width: 4),
                                            Expanded(
                                              child: Text(
                                                _getCategoriaNombre(
                                                  video["categoria"] ?? "",
                                                ),
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.green[600],
                                                  fontWeight: FontWeight.w500,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Flecha indicadora
                                  Icon(
                                    Icons.arrow_forward_ios,
                                    size: 16,
                                    color: Colors.grey[400],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getCategoriaNombre(String categoriaId) {
    final categoria = categorias.firstWhere(
      (cat) => cat["id"] == categoriaId,
      orElse: () => {"id": "", "nombre": "General"},
    );
    return categoria["nombre"]!;
  }
}
