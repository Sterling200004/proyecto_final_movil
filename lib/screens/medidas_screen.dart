import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'medidas_detalle_screen.dart';

class MedidasScreen extends StatefulWidget {
  @override
  _MedidasScreenState createState() => _MedidasScreenState();
}

class _MedidasScreenState extends State<MedidasScreen> {
  List<dynamic> medidas = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    cargarMedidas();
  }

  void cargarMedidas() async {
    final data = await ApiService.getMedidas();
    setState(() {
      medidas = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Medidas Ambientales")),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : medidas.isEmpty
          ? Center(child: Text("No hay medidas disponibles"))
          : ListView.builder(
        itemCount: medidas.length,
        itemBuilder: (context, index) {
          final medida = medidas[index];
          return Card(
            margin: EdgeInsets.all(10),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            elevation: 3,
            child: ListTile(
              leading: Text(
                medida["icono"] ?? "🌎",
                style: TextStyle(fontSize: 28),
              ),
              title: Text(medida["titulo"] ?? "",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(
                medida["descripcion"] ?? "",
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) =>
                        MedidasDetalleScreen(medida: medida)),
              ),
            ),
          );
        },
      ),
    );
  }
}