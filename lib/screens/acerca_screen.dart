import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class AcercaScreen extends StatelessWidget {
  void _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'No se pudo abrir $url';
    }
  }

  Widget _buildMiembro({
    required String nombre,
    required String matricula,
    required String telefono,
    required String telegram,
    required String fotoAsset,
  }) {
    return Card(
      color: Colors.grey[100]?.withOpacity(0.8),
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage(fotoAsset),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(nombre,
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text("Matrícula: $matricula",
                      style: TextStyle(fontSize: 14)),
                  SizedBox(height: 4),
                  Text("Tel: $telefono", style: TextStyle(fontSize: 14)),
                  SizedBox(height: 6),
                  Row(
                    children: [
                      IconButton(
                        icon: FaIcon(FontAwesomeIcons.phone, size: 18),
                        onPressed: () => _launchUrl("tel:$telefono"),
                      ),
                      IconButton(
                        icon: FaIcon(FontAwesomeIcons.telegram, size: 18),
                        onPressed: () => _launchUrl(telegram),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Acerca de"),
        centerTitle: true,
        backgroundColor: Colors.green[700], // estilo minimalista
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text("Equipo del Proyecto",
                  style:
                  TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 16),
              _buildMiembro(
                nombre: "Yelis Payero",
                matricula: "2023-0930",
                telefono: "+18091234567",
                telegram: "https://t.me/+SxHepjSBCmdiZGEx",
                fotoAsset: "assets/foto_yelis.jpg",
              ),
              _buildMiembro(
                nombre: "Sterling Vásquez",
                matricula: "2022-0260",
                telefono: "+18091234568",
                telegram: "https://t.me/+SxHepjSBCmdiZGEx",
                fotoAsset: "assets/foto_sterling.png",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
