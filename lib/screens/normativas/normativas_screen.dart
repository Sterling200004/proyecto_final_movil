import 'package:flutter/material.dart';
import 'package:proyecto_final_movil/services/api_service.dart';

class NormativasScreen extends StatefulWidget {
  @override
  _NormativasScreenState createState() => _NormativasScreenState();
}

class _NormativasScreenState extends State<NormativasScreen> {
  List<dynamic> _normativas = [];
  bool _isLoading = true;
  String? _selectedTipo;
  final _searchController = TextEditingController();

  final List<String> _tipos = ['ley', 'reglamento', 'decreto', 'resolución'];

  @override
  void initState() {
    super.initState();
    _loadNormativas();
  }

  Future<void> _loadNormativas() async {
    setState(() => _isLoading = true);

    final normativas = await ApiService.getNormativas(
      tipo: _selectedTipo,
      busqueda: _searchController.text.isEmpty ? null : _searchController.text,
    );

    setState(() {
      _normativas = normativas;
      _isLoading = false;
    });
  }

  void _filterNormativas() {
    _loadNormativas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Normativas Ambientales',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.green[700],
        elevation: 4,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Filtros
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    labelText: 'Buscar normativas',
                    prefixIcon: Icon(Icons.search),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        _filterNormativas();
                      },
                    ),
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => _filterNormativas(),
                ),
                SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: _selectedTipo,
                  decoration: InputDecoration(
                    labelText: 'Tipo de normativa',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    DropdownMenuItem(
                      value: null,
                      child: Text('Todos los tipos'),
                    ),
                    ..._tipos.map(
                      (tipo) => DropdownMenuItem(
                        value: tipo,
                        child: Text(tipo[0].toUpperCase() + tipo.substring(1)),
                      ),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() => _selectedTipo = value);
                    _filterNormativas();
                  },
                ),
              ],
            ),
          ),

          // Lista de normativas
          Expanded(
            child: _isLoading
                ? Center(child: CircularProgressIndicator())
                : _normativas.isEmpty
                ? Center(
                    child: Text(
                      'No se encontraron normativas',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _normativas.length,
                    itemBuilder: (context, index) {
                      final normativa = _normativas[index];
                      return Card(
                        margin: EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          contentPadding: EdgeInsets.all(16),
                          leading: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.green[100],
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.description,
                              color: Colors.green[700],
                            ),
                          ),
                          title: Text(
                            normativa['titulo'] ?? 'Sin título',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 4),
                              Text(
                                '${normativa['tipo'] ?? ''} ${normativa['numero'] ?? ''}',
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Publicado: ${normativa['fecha_publicacion'] ?? 'Fecha desconocida'}',
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                          trailing: Icon(Icons.arrow_forward_ios, size: 16),
                          onTap: () {
                            _showNormativaDetails(normativa);
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  void _showNormativaDetails(Map<String, dynamic> normativa) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(normativa['titulo'] ?? 'Normativa'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Tipo: ${normativa['tipo'] ?? 'No especificado'}',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                'Número: ${normativa['numero'] ?? 'No especificado'}',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                'Fecha: ${normativa['fecha_publicacion'] ?? 'No especificada'}',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              Text(
                normativa['descripcion'] ?? 'Sin descripción',
                textAlign: TextAlign.justify,
              ),
              SizedBox(height: 16),
              if (normativa['url_documento'] != null)
                ElevatedButton(
                  onPressed: () {
                    // Aquí puedes implementar la apertura del documento
                  },
                  child: Text('Ver documento completo'),
                ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
