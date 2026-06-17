import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'resumen_screen.dart';

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  
  final _formKey = GlobalKey<FormState>();

  // Controladores 
  final _nombreCtrl   = TextEditingController();
  final _correoCtrl   = TextEditingController();
  final _telefonoCtrl = TextEditingController();

  // Radio button
  String? _tipoParticipante;
  final List<String> _tipos = ['Estudiante', 'Profesional', 'Docente'];

  // Checkboxes
  final Map<String, bool> _tecnologias = {
    'Flutter':               false,
    'Inteligencia Artificial': false,
    'Ciberseguridad':        false,
    'Desarrollo Web':        false,
    'Bases de Datos':        false,
  };

  Color _cardColor = Colors.white;

  // Validación y guardado
  void _guardarRegistro() {
    
    if (!_formKey.currentState!.validate()) return;

    if (_tipoParticipante == null) {
      _mostrarSnackBar('⚠️ Debes seleccionar un tipo de participante.');
      return;
    }

    final seleccionadas = _tecnologias.entries
        .where((e) => e.value)
        .map((e) => e.key)
        .toList();

    if (seleccionadas.isEmpty) {
      _mostrarAlertDialog(
        'Tecnologías requeridas',
        'Debes seleccionar al menos una tecnología de interés.',
      );
      return;
    }

    // Navegación al resumen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ResumenScreen(
          nombre:        _nombreCtrl.text.trim(),
          correo:        _correoCtrl.text.trim(),
          telefono:      _telefonoCtrl.text.trim(),
          tipo:          _tipoParticipante!,
          tecnologias:   seleccionadas,
        ),
      ),
    );
  }

  // Ayudante de interfaz
  void _mostrarSnackBar(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: AppTheme.primaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _mostrarAlertDialog(String titulo, String mensaje) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.warning_amber_rounded, color: Colors.orange),
            const SizedBox(width: 8),
            Text(titulo),
          ],
        ),
        content: Text(mensaje),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Entendido'),
          ),
        ],
      ),
    );
  }

  // Widgets auxiliares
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

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    required String? Function(String?) validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: AppTheme.primaryColor),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppTheme.primaryColor, width: 2),
          ),
          filled: true,
          fillColor: AppTheme.bgColor,
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet    = screenWidth >= 600;

    return Scaffold(
      appBar: AppBar(title: const Text('Registro de Participante')),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: isTablet
              ? _buildTabletLayout()
              : _buildMobileLayout(),
        ),
      ),
    );
  }

  // Layout movíl
  Widget _buildMobileLayout() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _cardDatosPersonales(),
          _cardTipoParticipante(),
          _cardTecnologias(),
          _cardGestos(),
          _botonGuardar(),
        ],
      ),
    );
  }

  // Widget tablet
  Widget _buildTabletLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // Formulario — izquierda
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _cardDatosPersonales(),
                _cardTipoParticipante(),
                _cardTecnologias(),
                _cardGestos(),
                _botonGuardar(),
              ],
            ),
          ),
        ),

        // Vista previa — derecha
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Vista Previa',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    const Divider(height: 24),
                    const Icon(Icons.laptop_mac, size: 60, color: AppTheme.accentColor),
                    const SizedBox(height: 16),
                    Text('Completa el formulario para ver tu resumen aquí.',
                        style: TextStyle(color: Colors.grey[500], fontSize: 14)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Secciones del formulario
  Widget _cardDatosPersonales() {
    return _sectionCard(
      title: '👤 Datos Personales',
      child: Column(
        children: [
          _buildTextField(
            controller: _nombreCtrl,
            label: 'Nombre completo',
            icon: Icons.person,
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'El nombre es obligatorio' : null,
          ),
          _buildTextField(
            controller: _correoCtrl,
            label: 'Correo electrónico',
            icon: Icons.email,
            keyboardType: TextInputType.emailAddress,
            validator: (v) {
              if (v == null || v.trim().isEmpty) return 'El correo es obligatorio';
              if (!v.contains('@')) return 'Ingresa un correo válido';
              return null;
            },
          ),
          _buildTextField(
            controller: _telefonoCtrl,
            label: 'Teléfono',
            icon: Icons.phone,
            keyboardType: TextInputType.phone,
            validator: (_) => null, 
          ),
        ],
      ),
    );
  }

  Widget _cardTipoParticipante() {
    return _sectionCard(
      title: '🎓 Tipo de Participante',
      child: Column(
        children: _tipos.map((tipo) {
          return RadioListTile<String>(
            title: Text(tipo),
            value: tipo,
            groupValue: _tipoParticipante,
            activeColor: AppTheme.primaryColor,
            onChanged: (val) => setState(() => _tipoParticipante = val),
          );
        }).toList(),
      ),
    );
  }

  Widget _cardTecnologias() {
    return _sectionCard(
      title: '💡 Tecnologías de Interés',
      child: Column(
        children: _tecnologias.keys.map((tech) {
          return CheckboxListTile(
            title: Text(tech),
            value: _tecnologias[tech],
            activeColor: AppTheme.primaryColor,
            controlAffinity: ListTileControlAffinity.leading,
            onChanged: (val) =>
                setState(() => _tecnologias[tech] = val ?? false),
          );
        }).toList(),
      ),
    );
  }

  // Tarjeta interactiva
  Widget _cardGestos() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: GestureDetector(
      
        onTap: () => _mostrarSnackBar('👋 ¡Hola! Toque simple detectado.'),
        
        onDoubleTap: () => setState(() {
          _cardColor = _cardColor == Colors.white
              ? AppTheme.accentColor.withOpacity(0.2)
              : Colors.white;
        }),
        
        onLongPress: () => _mostrarAlertDialog(
          'Mantener presionado',
          'Esta tarjeta responde a gestos.',
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          decoration: BoxDecoration(
            color: _cardColor,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppTheme.primaryColor.withOpacity(0.15),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              const Icon(Icons.touch_app, color: AppTheme.primaryColor, size: 32),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Tarjeta Interactiva',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text('Toca · Doble toque · Mantén presionado',
                      style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _botonGuardar() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: _guardarRegistro,
        icon: const Icon(Icons.save),
        label: const Text('Guardar Registro'),
      ),
    );
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _correoCtrl.dispose();
    _telefonoCtrl.dispose();
    super.dispose();
  }
}