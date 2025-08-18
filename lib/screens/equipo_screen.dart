import 'package:flutter/material.dart';
import '../services/api_service.dart';

class EquipoScreen extends StatefulWidget {
  @override
  _EquipoScreenState createState() => _EquipoScreenState();
}

class _EquipoScreenState extends State<EquipoScreen> {
  List<dynamic> equipo = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    cargarEquipo();
  }

  void cargarEquipo() async {
    final data = await ApiService.getEquipo();
    setState(() {
      equipo = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Equipo del Ministerio")),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : equipo.isEmpty
          ? Center(child: Text("No hay miembros del equipo"))
          : ListView.builder(
        itemCount: equipo.length,
        itemBuilder: (context, index) {
          final miembro = equipo[index];
          return Card(
            elevation: 2,
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: miembro["foto"] != null
                    ? NetworkImage(miembro["foto"])
                    : null,
                child: miembro["foto"] == null
                    ? Icon(Icons.person, color: Colors.white)
                    : null,
                backgroundColor: Colors.grey[400],
              ),
              title: Text(miembro["nombre"] ?? "",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(miembro["cargo"] ?? "",
                  style: TextStyle(color: Colors.grey[700])),
            ),
          );
        },
      ),
    );
  }
}
