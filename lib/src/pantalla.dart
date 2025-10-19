import 'package:flutter/material.dart';

class FormularioControlScreen extends StatefulWidget {
  const FormularioControlScreen({super.key});

  @override
  State<FormularioControlScreen> createState() => _FormularioControlScreenState();
}

class _FormularioControlScreenState extends State<FormularioControlScreen> {
  // Controladores para los campos 
  final TextEditingController _nombresController = TextEditingController();
  final TextEditingController _apellidoPaternoController = TextEditingController();
  final TextEditingController _apellidoMaternoController = TextEditingController();
  final TextEditingController _usuarioController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _curpController = TextEditingController();

  // Variables para fechas y selecciones
  String _selectedDia = '1';
  String _selectedMes = 'Enero';
  String _selectedAno = '1990';
  String _selectedProvincia = 'Pichincha';
  String _selectedGenero = 'Femenino';

  // Listas para los dropdowns
  final List<String> _dias = List.generate(31, (index) => (index + 1).toString());
  final List<String> _meses = [
    'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
    'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre'
  ];
  final List<String> _anos = List.generate(74, (index) => (1950 + index).toString());
  final List<String> _provincias = [
    'Azuay', 'Bolívar', 'Cañar', 'Carchi', 'Chimborazo', 'Cotopaxi',
    'El Oro', 'Esmeraldas', 'Galápagos', 'Guayas', 'Imbabura',
    'Loja', 'Los Ríos', 'Manabí', 'Morona Santiago', 'Napo', 
    'Orellana', 'Pastaza', 'Pichincha', 'Santa Elena', 'Santo Domingo de los Tsáchilas',
    'Sucumbíos', 'Tungurahua', 'Zamora Chinchipe'
  ];

  @override
  void dispose() {
    _nombresController.dispose();
    _apellidoPaternoController.dispose();
    _apellidoMaternoController.dispose();
    _usuarioController.dispose();
    _passwordController.dispose();
    _curpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Sistema de Control',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 24,
            letterSpacing: 0.5,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.blue.shade800,
        elevation: 0,
        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header elegante
            _buildElegantHeader(),
            
            const SizedBox(height: 32),
            
            // Información personal
            _buildPersonalInfoSection(),
            
            const SizedBox(height: 24),
            
            // Fecha de nacimiento
            _buildDateSection(),
            
            const SizedBox(height: 24),
            
            // Provincia
            _buildProvinceSection(),
            
            const SizedBox(height: 24),
            
            // CURP
            _buildCURPSection(),
            
            const SizedBox(height: 24),
            
            // Usuario y contraseña
            _buildUserSection(),
            
            const SizedBox(height: 24),
            
            // Género
            _buildGenderSection(),
            
            const SizedBox(height: 40),
            
            // Botones de acción
            _buildElegantActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildElegantHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.blue.shade800,
            Colors.blue.shade600,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.shade300.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.person_outline,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Formulario de Registro',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Complete la información requerida',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            height: 4,
            width: 60,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.6),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalInfoSection() {
    return _buildElegantCard(
      child: Column(
        children: [
          _buildSectionHeader(
            icon: Icons.person,
            title: 'Información Personal',
            subtitle: 'Datos básicos del usuario',
          ),
          const SizedBox(height: 20),
          _buildElegantTextField('Nombre(s)', _nombresController, Icons.badge),
          const SizedBox(height: 16),
          _buildElegantTextField('Apellido Paterno', _apellidoPaternoController, Icons.family_restroom),
          const SizedBox(height: 16),
          _buildElegantTextField('Apellido Materno', _apellidoMaternoController, Icons.family_restroom),
        ],
      ),
    );
  }

  Widget _buildDateSection() {
    return _buildElegantCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            icon: Icons.cake,
            title: 'Fecha de Nacimiento',
            subtitle: 'Seleccione su fecha de nacimiento',
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildElegantDropdown('Día', _dias, _selectedDia, Icons.calendar_today, (value) {
                  setState(() {
                    _selectedDia = value!;
                  });
                }),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildElegantDropdown('Mes', _meses, _selectedMes, Icons.date_range, (value) {
                  setState(() {
                    _selectedMes = value!;
                  });
                }),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildElegantDropdown('Año', _anos, _selectedAno, Icons.calendar_month, (value) {
                  setState(() {
                    _selectedAno = value!;
                  });
                }),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProvinceSection() {
    return _buildElegantCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            icon: Icons.location_on,
            title: 'Provincia',
            subtitle: 'Seleccione su provincia',
          ),
          const SizedBox(height: 20),
          _buildElegantDropdown('Provincia', _provincias, _selectedProvincia, Icons.place, (value) {
            setState(() {
              _selectedProvincia = value!;
            });
          }),
        ],
      ),
    );
  }

  Widget _buildCURPSection() {
    return _buildElegantCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            icon: Icons.fingerprint,
            title: 'CURP',
            subtitle: 'Ingrese su código único',
          ),
          const SizedBox(height: 20),
          _buildElegantTextField('Código CURP', _curpController, Icons.qr_code),
        ],
      ),
    );
  }

  Widget _buildUserSection() {
    return _buildElegantCard(
      child: Column(
        children: [
          _buildSectionHeader(
            icon: Icons.security,
            title: 'Credenciales',
            subtitle: 'Usuario y contraseña',
          ),
          const SizedBox(height: 20),
          _buildElegantTextField('Usuario', _usuarioController, Icons.person_add),
          const SizedBox(height: 16),
          _buildElegantPasswordField(),
        ],
      ),
    );
  }

  Widget _buildGenderSection() {
    return _buildElegantCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            icon: Icons.people,
            title: 'Género',
            subtitle: 'Seleccione su género',
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildElegantRadioOption(
                  'Femenino',
                  Icons.female,
                  'Femenino',
                  _selectedGenero,
                  Colors.pink.shade400,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildElegantRadioOption(
                  'Masculino',
                  Icons.male,
                  'Masculino',
                  _selectedGenero,
                  Colors.blue.shade400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildElegantActionButtons() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 56,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.green.shade600,
                  Colors.green.shade400,
                ],
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.green.shade300.withOpacity(0.4),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ElevatedButton.icon(
              onPressed: () {
                _showElegantSnackBar('Información guardada exitosamente', Icons.check_circle, Colors.green);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.save_alt, color: Colors.white, size: 22),
              label: const Text(
                'Guardar',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Container(
            height: 56,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade400),
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
            ),
            child: TextButton.icon(
              onPressed: () {
                _showElegantSnackBar('Saliendo del formulario', Icons.exit_to_app, Colors.blue);
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.grey.shade700,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: Icon(Icons.logout, color: Colors.grey.shade600, size: 22),
              label: const Text(
                'Salir',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Componentes elegantes reutilizables
  Widget _buildElegantCard({required Widget child}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200.withOpacity(0.8),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: Colors.grey.shade100,
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: child,
      ),
    );
  }

  Widget _buildSectionHeader({required IconData icon, required String title, required String subtitle}) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: Colors.blue.shade700,
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade800,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildElegantTextField(String label, TextEditingController controller, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.grey.shade700,
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.grey.shade300,
              width: 1.5,
            ),
          ),
          child: TextField(
            controller: controller,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              hintText: 'Ingrese $label',
              hintStyle: TextStyle(
                color: Colors.grey.shade400,
                fontWeight: FontWeight.w400,
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              prefixIcon: Icon(
                icon,
                color: Colors.blue.shade600,
                size: 20,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildElegantPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Contraseña',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color.fromARGB(255, 97, 97, 97),
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.grey.shade300,
              width: 1.5,
            ),
          ),
          child: TextField(
            controller: _passwordController,
            obscureText: true,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              hintText: 'Ingrese su contraseña',
              hintStyle: TextStyle(
                color: Colors.grey.shade400,
                fontWeight: FontWeight.w400,
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              prefixIcon: Icon(
                Icons.lock_outline,
                color: Colors.blue.shade600,
                size: 20,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildElegantDropdown(String label, List<String> items, String value, IconData icon, Function(String?) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.grey.shade700,
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.grey.shade300,
              width: 1.5,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              underline: const SizedBox(),
              icon: Icon(Icons.arrow_drop_down, color: Colors.blue.shade600),
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
              items: items.map((String item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Row(
                    children: [
                      Icon(icon, size: 18, color: Colors.blue.shade600),
                      const SizedBox(width: 12),
                      Text(item),
                    ],
                  ),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildElegantRadioOption(String title, IconData icon, String value, String groupValue, Color color) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: groupValue == value ? color : Colors.grey.shade300,
          width: groupValue == value ? 2 : 1.5,
        ),
        color: groupValue == value ? color.withOpacity(0.1) : Colors.white,
      ),
      child: RadioListTile<String>(
        title: Row(
          children: [
            Icon(icon, color: groupValue == value ? color : Colors.grey.shade600, size: 18),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: groupValue == value ? color : Colors.grey.shade700,
              ),
            ),
          ],
        ),
        value: value,
        groupValue: groupValue,
        onChanged: (value) {
          setState(() {
            _selectedGenero = value!;
          });
        },
        activeColor: color,
        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      ),
    );
  }

  void _showElegantSnackBar(String message, IconData icon, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: Colors.white, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: color,
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 6,
      ),
    );
  }
}