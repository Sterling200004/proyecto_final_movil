import 'dart:async';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> imagenes = [
    "assets/slide1.jpg",
    "assets/slide2.jpg",
    "assets/slide3.jpg",
    "assets/slide4.jpg",
    "assets/slide5.jpg",
  ];
  final List<String> mensajes = [
    "🌱 Cuidemos nuestro planeta",
    "💧 El agua es vida, protégela",
    "🌳 Conserva los bosques",
    "🐢 Protege la biodiversidad",
    "☀️ Energía limpia, futuro sostenible",
  ];
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _timer;
  bool _isLoggedIn = false;
  Map<String, dynamic>? _usuario;

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    await _checkLogin();
    _startAutoSlider();
  }

  void _startAutoSlider() {
    _timer = Timer.periodic(Duration(seconds: 3), (timer) {
      if (_currentPage < imagenes.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      _pageController.animateToPage(
        _currentPage,
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  Future<void> _checkLogin() async {
    bool loggedIn = await AuthService.isLoggedIn();
    Map<String, dynamic>? user = await AuthService.getUsuario();
    setState(() {
      _isLoggedIn = loggedIn;
      _usuario = loggedIn ? user : null;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_isLoggedIn) {
          bool confirm = await _showLogoutConfirmationDialog();
          if (confirm) await _logout();
          return false;
        }
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Medio Ambiente RD",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          backgroundColor: Colors.green[700],
          elevation: 4,
          centerTitle: true,
          automaticallyImplyLeading: false,
          actions: (_isLoggedIn
              ? [
                  PopupMenuButton<String>(
                    icon: CircleAvatar(
                      child: Icon(Icons.person, color: Colors.green[700]),
                      backgroundColor: Colors.white,
                    ),
                    onSelected: (value) async {
                      if (value == "logout") {
                        bool confirm = await _showLogoutConfirmationDialog();
                        if (confirm) await _logout();
                      } else {
                        Navigator.pushNamed(context, value);
                      }
                    },
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        enabled: false,
                        child: Column(
                          children: [
                            Text(
                              "${_usuario?["nombre"] ?? ""} ${_usuario?["apellido"] ?? ""}",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              _usuario?["correo"] ?? "",
                              style: TextStyle(fontSize: 12),
                            ),
                            Divider(),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        value: "/mis_reportes",
                        child: Row(
                          children: [
                            Icon(Icons.assignment, color: Colors.green[700]),
                            SizedBox(width: 8),
                            Text("Mis Reportes"),
                          ],
                        ),
                      ),

                      PopupMenuItem(
                        value: "logout",
                        child: Row(
                          children: [
                            Icon(Icons.logout, color: Colors.red),
                            SizedBox(width: 8),
                            Text("Cerrar Sesión"),
                          ],
                        ),
                      ),
                    ],
                  ),
                ]
              : []),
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
            child: Column(
              children: [
                _buildSlider(),
                _buildSectionTitle("Menú Principal"),
                _buildOptions(opciones),
                if (_isLoggedIn) ...[
                  _buildSectionTitle("Funciones Especiales"),
                  _buildOptions(opcionesExtra),
                ] else ...[
                  SizedBox(height: 20),
                  _buildLoginButton(context),
                ],
                SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<bool> _showLogoutConfirmationDialog() async {
    return (await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text("Cerrar Sesión"),
            content: Text("¿Estás seguro de que deseas cerrar sesión?"),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text("Cancelar"),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: Text("Cerrar Sesión"),
              ),
            ],
          ),
        )) ??
        false;
  }

  Future<void> _logout() async {
    await AuthService.logout();
    await _checkLogin();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Sesión cerrada correctamente"),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );

    Navigator.pushNamedAndRemoveUntil(context, "/login", (route) => false);
  }

  Widget _buildSlider() {
    return Container(
      margin: EdgeInsets.all(16),
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.4),
            spreadRadius: 2,
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              itemCount: imagenes.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(imagenes[index], fit: BoxFit.cover),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.7),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          mensajes[index],
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            shadows: [
                              Shadow(
                                color: Colors.black,
                                blurRadius: 10,
                                offset: Offset(2, 2),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            Positioned(
              bottom: 10,
              right: 10,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  "${_currentPage + 1}/${imagenes.length}",
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
      child: Row(
        children: [
          Icon(Icons.dashboard, color: Colors.green[700], size: 24),
          SizedBox(width: 10),
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.green[800],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptions(List<Map<String, dynamic>> opciones) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: opciones.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(bottom: 12),
            child: Material(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
              elevation: 2,
              child: InkWell(
                onTap: () =>
                    Navigator.pushNamed(context, opciones[index]["ruta"]),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.green[100]!, width: 1),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: opciones[index]["color"].withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          opciones[index]["icono"],
                          color: opciones[index]["color"],
                          size: 28,
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          opciones[index]["titulo"],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[800],
                          ),
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: Colors.grey[500],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLoginButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Material(
        borderRadius: BorderRadius.circular(12),
        color: Colors.green[700],
        elevation: 3,
        child: InkWell(
          onTap: () {
            Navigator.pushNamed(context, '/login').then((_) => _checkLogin());
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: EdgeInsets.all(20),
            width: double.infinity,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.login, color: Colors.white, size: 24),
                    SizedBox(width: 12),
                    Text(
                      "Iniciar Sesión",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  "Accede para ver funciones adicionales",
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  final List<Map<String, dynamic>> opciones = [
    {
      "titulo": "Sobre Nosotros",
      "ruta": "/sobre_nosotros",
      "icono": Icons.info,
      "color": Color(0xFF2E7D32),
    },
    {
      "titulo": "Servicios",
      "ruta": "/servicios",
      "icono": Icons.miscellaneous_services,
      "color": Color(0xFF1565C0),
    },
    {
      "titulo": "Noticias",
      "ruta": "/noticias",
      "icono": Icons.article,
      "color": Color(0xFF6A1B9A),
    },
    {
      "titulo": "Videos Educativos",
      "ruta": "/videos",
      "icono": Icons.video_library,
      "color": Color(0xFFC2185B),
    },
    {
      "titulo": "Áreas Protegidas",
      "ruta": "/areas_protegidas",
      "icono": Icons.park,
      "color": Color(0xFF388E3C),
    },
    {
      "titulo": "Mapa",
      "ruta": "/mapa",
      "icono": Icons.map,
      "color": Color(0xFFF57C00),
    },
    {
      "titulo": "Medidas",
      "ruta": "/medidas",
      "icono": Icons.gavel,
      "color": Color(0xFF7B1FA2),
    },
    {
      "titulo": "Equipo",
      "ruta": "/equipo",
      "icono": Icons.people,
      "color": Color(0xFF0288D1),
    },
    {
      "titulo": "Voluntariado",
      "ruta": "/voluntariado",
      "icono": Icons.volunteer_activism,
      "color": Color(0xFFD32F2F),
    },
    {
      "titulo": "Acerca de",
      "ruta": "/acerca",
      "icono": Icons.help,
      "color": Color(0xFF455A64),
    },
  ];

  final List<Map<String, dynamic>> opcionesExtra = [
    {
      "titulo": "Normativas Ambientales",
      "ruta": "/normativas",
      "icono": Icons.menu_book,
      "color": Color(0xFF2E7D32),
    },
    {
      "titulo": "Reportar Daño Ambiental",
      "ruta": "/crear_reporte",
      "icono": Icons.report_problem,
      "color": Color(0xFFD32F2F),
    },
    {
      "titulo": "Mapa de Reporte",
      "ruta": "/mapa_reportes",
      "icono": Icons.map_outlined,
      "color": Color(0xFF0288D1),
    },
  ];
}
