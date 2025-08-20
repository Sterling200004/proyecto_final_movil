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
      appBar: AppBar(
        title: Text(
          "Equipo del Ministerio",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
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
        child: isLoading
            ? Center(child: CircularProgressIndicator())
            : equipo.isEmpty
            ? Center(
                child: Text(
                  "No hay miembros del equipo",
                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                ),
              )
            : ListView.builder(
                padding: EdgeInsets.all(16),
                itemCount: equipo.length,
                itemBuilder: (context, index) {
                  final miembro = equipo[index];
                  return Container(
                    margin: EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Material(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          children: [
                            // Avatar
                            Container(
                              width: 70,
                              height: 70,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.green[100]!,
                                  width: 2,
                                ),
                              ),
                              child: ClipOval(
                                child: miembro["foto"] != null
                                    ? Image.network(
                                        miembro["foto"],
                                        width: 70,
                                        height: 70,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                              return _buildPlaceholderAvatar();
                                            },
                                        loadingBuilder:
                                            (
                                              BuildContext context,
                                              Widget child,
                                              ImageChunkEvent? loadingProgress,
                                            ) {
                                              if (loadingProgress == null)
                                                return child;
                                              return Container(
                                                width: 70,
                                                height: 70,
                                                color: Colors.grey[200],
                                                child: Center(
                                                  child: CircularProgressIndicator(
                                                    value:
                                                        loadingProgress
                                                                .expectedTotalBytes !=
                                                            null
                                                        ? loadingProgress
                                                                  .cumulativeBytesLoaded /
                                                              loadingProgress
                                                                  .expectedTotalBytes!
                                                        : null,
                                                  ),
                                                ),
                                              );
                                            },
                                      )
                                    : _buildPlaceholderAvatar(),
                              ),
                            ),
                            SizedBox(width: 16),
                            // Información
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    miembro["nombre"] ?? "Nombre no disponible",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green[800],
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    miembro["cargo"] ?? "Cargo no especificado",
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[700],
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(height: 6),
                                  if (miembro["departamento"] != null)
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.green[50],
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        miembro["departamento"],
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.green[700],
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            // Icono de contacto (si hay información adicional)
                            if (miembro["email"] != null ||
                                miembro["telefono"] != null)
                              IconButton(
                                icon: Icon(
                                  Icons.info_outline,
                                  color: Colors.green[600],
                                ),
                                onPressed: () {
                                  _mostrarInfoContacto(context, miembro);
                                },
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }

  Widget _buildPlaceholderAvatar() {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        color: Colors.green[100],
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.person, size: 30, color: Colors.green[600]),
    );
  }

  void _mostrarInfoContacto(
    BuildContext context,
    Map<String, dynamic> miembro,
  ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  miembro["nombre"] ?? "Miembro del equipo",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.green[800],
                  ),
                ),
                SizedBox(height: 16),
                if (miembro["email"] != null)
                  _buildInfoItem(Icons.email, miembro["email"]),
                if (miembro["telefono"] != null)
                  _buildInfoItem(Icons.phone, miembro["telefono"]),
                if (miembro["departamento"] != null)
                  _buildInfoItem(Icons.work, miembro["departamento"]),
                SizedBox(height: 20),
                Center(
                  child: Material(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.green[700],
                    child: InkWell(
                      onTap: () => Navigator.pop(context),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 10,
                        ),
                        child: Text(
                          "Cerrar",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: Colors.green[600], size: 20),
          SizedBox(width: 12),
          Expanded(child: Text(text, style: TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}
