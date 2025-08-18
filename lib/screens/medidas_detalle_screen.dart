import 'package:flutter/material.dart';

class MedidasDetalleScreen extends StatelessWidget {
  final Map<String, dynamic> medida;

  const MedidasDetalleScreen({required this.medida});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detalle de la Medida")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (medida["titulo"] != null)
              Text(medida["titulo"],
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            if (medida["foto"] != null && medida["foto"].toString().isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  medida["foto"],
                  fit: BoxFit.cover,
                ),
              ),
            SizedBox(height: 10),
            if (medida["descripcion"] != null)
              Text(
                medida["descripcion"],
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
          ],
        ),
      ),
    );
  }
}