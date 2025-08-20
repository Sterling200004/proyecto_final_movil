import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/auth/recover_password_screen.dart';

import 'package:proyecto_final_movil/screens/normativas/normativas_screen.dart';
import 'package:proyecto_final_movil/screens/reportes/crear_reporte_screen.dart';
import 'package:proyecto_final_movil/screens/reportes/mis_reportes_screen.dart';
import 'package:proyecto_final_movil/screens/mapa_reporte_screen.dart';

import 'screens/mapa_screen.dart';
import 'screens/medidas_screen.dart';
import 'screens/medidas_detalle_screen.dart';
import 'screens/equipo_screen.dart';
import 'screens/voluntariado_screen.dart';
import 'screens/acerca_screen.dart';

import 'screens/sobre_nosotros_screen.dart';
import 'screens/servicios_screen.dart';
import 'screens/servicio_detalle_screen.dart';
import 'screens/noticias_screen.dart';
import 'screens/noticia_detalle_screen.dart';
import 'screens/videos_screen.dart';
import 'screens/areas_protegidas_screen.dart';
import 'screens/area_detalle_screen.dart';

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
        '/login': (context) => LoginScreen(),
        '/register': (context) => RegisterScreen(),
        '/recover_password': (context) => RecoverPasswordScreen(),
        '/home': (context) => HomeScreen(),
        '/mapa': (context) => MapaScreen(),
        '/medidas': (context) => MedidasScreen(),
        '/equipo': (context) => EquipoScreen(),
        '/voluntariado': (context) => VoluntariadoScreen(),
        '/acerca': (context) => AcercaScreen(),
        '/sobre_nosotros': (context) => SobreNosotrosScreen(),
        '/servicios': (context) => ServiciosScreen(),
        '/noticias': (context) => NoticiasScreen(),
        '/videos': (context) => VideosScreen(),
        '/areas_protegidas': (context) => AreasProtegidasScreen(),

        // Rutas de normativas y reportes
        '/normativas': (context) => NormativasScreen(),
        '/crear_reporte': (context) => CrearReporteScreen(),
        '/mis_reportes': (context) => MisReportesScreen(),
        '/mapa_reportes': (context) => MapaReporteScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/medida_detalle') {
          final medida = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (context) => MedidasDetalleScreen(medida: medida),
          );
        }

        if (settings.name == '/servicio_detalle') {
          final servicio = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (context) => ServicioDetalleScreen(servicio: servicio),
          );
        }

        if (settings.name == '/noticia_detalle') {
          final noticia = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (context) => NoticiaDetalleScreen(noticia: noticia),
          );
        }

        if (settings.name == '/area_detalle') {
          final area = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (context) => AreaDetalleScreen(area: area),
          );
        }

        return null;
      },
    );
  }
}
