import 'package:flutter/material.dart';
import 'dart:async';
import '../services/api_service.dart';
import 'area_detalle_screen.dart';

class AreasProtegidasScreen extends StatefulWidget {
  @override
  _AreasProtegidasScreenState createState() => _AreasProtegidasScreenState();
}

class _AreasProtegidasScreenState extends State<AreasProtegidasScreen> {
  String? tipoSeleccionado;
  String busqueda = "";
  late Future<List<dynamic>> _futureAreas;
  Timer? _debounceTimer;

  final List<Map<String, String>> tipos = [
    {"id": "", "nombre": "Todos"},
    {"id": "parque_nacional", "nombre": "Parques Nacionales"},
    {"id": "reserva_cientifica", "nombre": "Reservas Científicas"},
    {"id": "monumento_natural", "nombre": "Monumentos Naturales"},
    {"id": "refugio_vida_silvestre", "nombre": "Refugios de Vida Silvestre"},
  ];

  @override
  void initState() {
    super.initState();
    _futureAreas = ApiService.getAreasProtegidasFiltro();
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }

  void _filtrar() {
    setState(() {
      _futureAreas = ApiService.getAreasProtegidasFiltro(
        tipo: (tipoSeleccionado != null && tipoSeleccionado!.isNotEmpty)
            ? tipoSeleccionado
            : null,
        busqueda: busqueda.isNotEmpty ? busqueda : null,
      );
    });
  }

  void _onSearchChanged(String value) {
    if (_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();

    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      setState(() {
        busqueda = value;
        _filtrar();
      });
    });
  }

  String _obtenerImagenPorDefecto(String? tipo) {
    switch (tipo) {
      case "Parque Nacional":
        return "assets/parque_nacional.jpeg";
      case "Reserva Científica":
        return "assets/reservas.jpg";
      case "Monumento Natural":
        return "assets/monumento.jpg";
      case "Refugio de Vida Silvestre":
        return "assets/refugios.jpg";
      default:
        return "assets/parque_nacional.jpeg";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Areas Protegidas",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.green[700],
        elevation: 4,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // FILTROS
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: tipoSeleccionado ?? "",
                          isExpanded: true,
                          items: tipos.map((t) {
                            return DropdownMenuItem(
                              value: t["id"],
                              child: Text(t["nombre"]!),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              tipoSeleccionado = value;
                              _filtrar();
                            });
                          },
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  flex: 3,
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: "Buscar por nombre",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      suffixIcon: Icon(Icons.search),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    ),
                    onChanged: _onSearchChanged,
                  ),
                ),
              ],
            ),
          ),

          // LISTADO
          Expanded(
            child: FutureBuilder<List<dynamic>>(
              future: _futureAreas,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text("Error al cargar las áreas."));
                }
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(child: Text("No se encontraron áreas."));
                }

                final areas = snapshot.data!;
                return ListView.builder(
                  padding: EdgeInsets.all(10),
                  itemCount: areas.length,
                  itemBuilder: (context, index) {
                    final area = areas[index];

                    // Determinar la imagen a usar
                    final imagen =
                        (area["imagen"] != null &&
                            area["imagen"].toString().isNotEmpty)
                        ? area["imagen"].toString()
                        : _obtenerImagenPorDefecto(area["tipo"]);

                    return Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 4,
                      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(15),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  AreaDetalleScreen(area: area),
                            ),
                          );
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(15),
                              ),
                              child: Image.asset(
                                imagen, // Ya contiene la ruta correcta
                                height: 180,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  // Si falla la carga de la imagen, mostrar icono
                                  return Container(
                                    height: 180,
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
                            Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    area["nombre"] ?? "Sin nombre",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green.shade700,
                                    ),
                                  ),
                                  SizedBox(height: 6),
                                  Text(
                                    area["tipo"]
                                            ?.toString()
                                            .replaceAll("_", " ")
                                            .toUpperCase() ??
                                        "",
                                    style: TextStyle(
                                      color: Colors.grey[600],
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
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
    );
  }
}
