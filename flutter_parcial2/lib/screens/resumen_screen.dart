import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';

class ResumenScreen extends StatelessWidget {
  final String nombre;
  final String correo;
  final String telefono;
  final String tipo;
  final List<String> tecnologias;

  const ResumenScreen({
    super.key,
    required this.nombre,
    required this.correo,
    required this.telefono,
    required this.tipo,
    required this.tecnologias,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet    = screenWidth >= 600;

    return Scaffold(
      appBar: AppBar(title: const Text('Resumen de Registro')),
      body: SafeArea(
        child: isTablet
            ? _buildTabletLayout(context)
            : _buildMobileLayout(context),
      ),
    );
  }

  // Layout movíl
  Widget _buildMobileLayout(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _headerExito(),
          const SizedBox(height: 16),
          _cardDatosPersonales(),
          _cardTipo(),
          _cardTecnologias(),
          const SizedBox(height: 8),
          _botonVolverInicio(context),
        ],
      ),
    );
  }

  // Layout tablet
  Widget _buildTabletLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
    
        // Izquierda - datos
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _cardDatosPersonales(),
                _cardTipo(),
                _cardTecnologias(),
                const SizedBox(height: 8),
                _botonVolverInicio(context),
              ],
            ),
          ),
        ),
    
        // Derecha - mensaje
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.check_circle,
                        color: Colors.green, size: 80),
                    const SizedBox(height: 20),
                    const Text(
                      '¡Registro Exitoso!',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Hola, $nombre 👋\nTe esperamos en\nTech Events Panamá.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Icon(Icons.laptop_mac,
                        size: 60, color: AppTheme.accentColor),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Widgets
  Widget _headerExito() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.primaryColor, AppTheme.accentColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          const Icon(Icons.check_circle, color: Colors.white, size: 56),
          const SizedBox(height: 12),
          const Text(
            '¡Registro Exitoso!',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Bienvenido, $nombre',
            style: const TextStyle(fontSize: 15, color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _cardDatosPersonales() {
    return _sectionCard(
      title: '👤 Datos Personales',
      child: Column(
        children: [
          _infoRow(Icons.person,  'Nombre',  nombre),
          _infoRow(Icons.email,   'Correo',  correo),
          _infoRow(Icons.phone,   'Teléfono',
              telefono.isEmpty ? 'No proporcionado' : telefono),
        ],
      ),
    );
  }

  Widget _cardTipo() {
    return _sectionCard(
      title: '🎓 Tipo de Participante',
      child: Row(
        children: [
          const Icon(Icons.badge, color: AppTheme.primaryColor),
          const SizedBox(width: 12),
          Text(
            tipo,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _cardTecnologias() {
    return _sectionCard(
      title: '💡 Tecnologías Seleccionadas',
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: tecnologias.map((tech) {
          return Chip(
            avatar: const Icon(Icons.code,
                size: 16, color: Colors.white),
            label: Text(
              tech,
              style: const TextStyle(color: Colors.white, fontSize: 13),
            ),
            backgroundColor: AppTheme.primaryColor,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          );
        }).toList(),
      ),
    );
  }

  Widget _sectionCard({required String title, required Widget child}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
            const Divider(height: 20),
            child,
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.accentColor, size: 20),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: TextStyle(fontSize: 12, color: Colors.grey[500])),
              Text(value,
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _botonVolverInicio(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {
          // Limpia
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const HomeScreen()),
            (route) => false,
          );
        },
        icon: const Icon(Icons.home),
        label: const Text('Volver al Inicio'),
      ),
    );
  }
}