import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/mapa_screen.dart';
import 'screens/medidas_screen.dart';
import 'screens/medidas_detalle_screen.dart';
import 'screens/equipo_screen.dart';
import 'screens/voluntariado_screen.dart';
import 'screens/acerca_screen.dart';

void main() {
  runApp(MedioAmbienteApp());
}

class MedioAmbienteApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Medio Ambiente',
      theme: ThemeData(primarySwatch: Colors.green),
      routes: {
        '/': (context) => HomeScreen(),
        '/mapa': (context) => MapaScreen(),
        '/medidas': (context) => MedidasScreen(),
        '/equipo': (context) => EquipoScreen(),
        '/voluntariado': (context) => VoluntariadoScreen(),
        '/acerca': (context) => AcercaScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/medida_detalle') {
          final medida = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
              builder: (context) => MedidasDetalleScreen(medida: medida));
        }
        return null;
      },
    );
  }
}
