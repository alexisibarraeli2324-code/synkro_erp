import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_styles.dart';

class DatosPersonalesScreen extends StatefulWidget {
  const DatosPersonalesScreen({super.key});

  @override
  State<DatosPersonalesScreen> createState() => _DatosPersonalesScreenState();
}

class _DatosPersonalesScreenState extends State<DatosPersonalesScreen> {
  final TextEditingController _nombre = TextEditingController(text: 'Ing. Uriel Cambron Hernandez');
  final TextEditingController _correo = TextEditingController(text: 'uriel.cambron@synkro.com');
  final TextEditingController _telefono = TextEditingController(text: '+52 55 1234 5678');
  final TextEditingController _puesto = TextEditingController(text: 'Administrador Senior');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrow_left, color: AppStyles.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Datos Personales', style: TextStyle(color: AppStyles.textPrimary, fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: AppStyles.cardDecoration.copyWith(borderRadius: BorderRadius.circular(32)),
              child: Column(
                children: [
                  _field(LucideIcons.user, 'Nombre Completo', _nombre),
                  _field(LucideIcons.mail, 'Correo Electrónico', _correo),
                  _field(LucideIcons.phone, 'Teléfono', _telefono),
                  _field(LucideIcons.briefcase, 'Puesto / Cargo', _puesto),
                ],
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (c) => AlertDialog(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                      title: const Text('Éxito', style: TextStyle(fontWeight: FontWeight.w900)),
                      content: const Text('Tus datos han sido actualizados correctamente.', style: TextStyle(fontWeight: FontWeight.w500)),
                      actions: [TextButton(onPressed: () { Navigator.pop(c); Navigator.pop(context); }, child: const Text('OK', style: TextStyle(fontWeight: FontWeight.w900, color: AppStyles.primary)))]
                    )
                  );
                },
                style: ElevatedButton.styleFrom(backgroundColor: AppStyles.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), elevation: 8, shadowColor: AppStyles.primary.withOpacity(0.3)),
                child: const Text('Guardar Cambios', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(IconData icon, String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.toUpperCase(), style: const TextStyle(fontSize: 10, fontStyle: FontStyle.normal, fontWeight: FontWeight.bold, color: AppStyles.textMuted, letterSpacing: 1.5)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFF1F5F9))),
            child: TextField(
              controller: controller,
              style: const TextStyle(fontWeight: FontWeight.w600, color: AppStyles.textPrimary),
              decoration: InputDecoration(icon: Icon(icon, color: AppStyles.primary, size: 20), border: InputBorder.none, contentPadding: const EdgeInsets.symmetric(vertical: 16)),
            ),
          ),
        ],
      ),
    );
  }
}

class SeguridadScreen extends StatefulWidget {
  const SeguridadScreen({super.key});

  @override
  State<SeguridadScreen> createState() => _SeguridadScreenState();
}

class _SeguridadScreenState extends State<SeguridadScreen> {
  bool _biometrics = false;
  final TextEditingController _passActual = TextEditingController();
  final TextEditingController _passNueva = TextEditingController();
  final TextEditingController _passConf = TextEditingController();
  bool _showPass = false;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _biometrics = prefs.getBool('@pref_biometrics') ?? false);
  }

  Future<void> _toggleBiometrics(bool val) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _biometrics = val);
    await prefs.setBool('@pref_biometrics', val);
    if (val && mounted) {
      showDialog(
        context: context,
        builder: (c) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          title: const Text('Seguridad', style: TextStyle(fontWeight: FontWeight.w900)),
          content: const Text('Acceso biométrico activado correctamente.', style: TextStyle(fontWeight: FontWeight.w500)),
          actions: [TextButton(onPressed: () => Navigator.pop(c), child: const Text('OK', style: TextStyle(fontWeight: FontWeight.w900, color: AppStyles.primary)))]
        )
      );
    }
  }

  void _showChangePassModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          padding: const EdgeInsets.all(32),
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(40))),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Nueva Clave', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppStyles.textPrimary)),
                  IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(LucideIcons.x, color: AppStyles.textSecondary)),
                ],
              ),
              const SizedBox(height: 32),
              _passField('CONTRASEÑA ACTUAL', _passActual, setModalState),
              _passField('NUEVA CONTRASEÑA', _passNueva, setModalState),
              _passField('CONFIRMAR CONTRASEÑA', _passConf, setModalState),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () {
                    if (_passActual.text.isEmpty || _passNueva.text.isEmpty || _passConf.text.isEmpty) {
                      _alert('Error', 'Por favor completa todos los campos.');
                      return;
                    }
                    if (_passNueva.text != _passConf.text) {
                      _alert('Error', 'La nueva contraseña y la confirmación no coinciden.');
                      return;
                    }
                    Navigator.pop(context);
                    _alert('Éxito', 'Tu contraseña ha sido actualizada correctamente.');
                    _passActual.clear(); _passNueva.clear(); _passConf.clear();
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: AppStyles.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                  child: const Text('Actualizar Ahora', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18)),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  void _alert(String t, String m) {
    showDialog(
      context: context,
      builder: (c) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: Text(t, style: const TextStyle(fontWeight: FontWeight.w900)),
        content: Text(m, style: const TextStyle(fontWeight: FontWeight.w500)),
        actions: [TextButton(onPressed: () => Navigator.pop(c), child: const Text('OK', style: TextStyle(fontWeight: FontWeight.w900, color: AppStyles.primary)))]
      )
    );
  }

  Widget _passField(String l, TextEditingController c, StateSetter setModalState) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: AppStyles.textMuted, letterSpacing: 1.5)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
            child: TextField(
              controller: c,
              obscureText: !_showPass,
              style: const TextStyle(fontWeight: FontWeight.bold, color: AppStyles.textPrimary),
              decoration: InputDecoration(
                hintText: '••••••••',
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 18),
                suffixIcon: IconButton(
                  icon: Icon(_showPass ? LucideIcons.eye_off : LucideIcons.eye, color: AppStyles.textMuted, size: 18),
                  onPressed: () => setModalState(() => _showPass = !_showPass),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(LucideIcons.arrow_left, color: AppStyles.primary), onPressed: () => Navigator.pop(context)),
        title: const Text('Seguridad', style: TextStyle(color: AppStyles.textPrimary, fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('CONFIGURACIÓN DE ACCESO', style: AppStyles.labelStyle),
            const SizedBox(height: 16),
            _option(LucideIcons.lock, 'Cambiar Contraseña', 'Actualiza tu clave de acceso regularmente', onTap: _showChangePassModal),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: AppStyles.cardDecoration.copyWith(borderRadius: BorderRadius.circular(24)),
              child: Row(
                children: [
                  Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: const Color(0xFFEEF2FF), borderRadius: BorderRadius.circular(16)), child: const Icon(LucideIcons.shield, color: AppStyles.primary, size: 22)),
                  const SizedBox(width: 16),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [Text('Face ID / Huella Digital', style: TextStyle(fontWeight: FontWeight.bold, color: AppStyles.textPrimary, fontSize: 16)), Text('Activa el acceso rápido seguro', style: TextStyle(fontSize: 12, color: AppStyles.textSecondary))])),
                  Switch(value: _biometrics, onChanged: _toggleBiometrics, activeColor: AppStyles.primary),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(color: const Color(0xFFF0FDF4), borderRadius: BorderRadius.circular(32), border: Border.all(color: const Color(0xFFDCFCE7))),
              child: Column(
                children: [
                  Container(padding: const EdgeInsets.all(12), decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle), child: const Icon(LucideIcons.shield_check, size: 36, color: Color(0xFF16A34A))),
                  const SizedBox(height: 16),
                  const Text('Tu cuenta está protegida', style: TextStyle(color: Color(0xFF14532D), fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 8),
                  const Text('Hemos detectado que tu nivel de seguridad es óptimo. Sigue así para mantener tus datos a salvo.', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF166534), fontSize: 12, height: 1.5)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _option(IconData icon, String title, String desc, {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: AppStyles.cardDecoration.copyWith(borderRadius: BorderRadius.circular(24)),
        child: Row(
          children: [
            Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: const Color(0xFFEEF2FF), borderRadius: BorderRadius.circular(16)), child: Icon(icon, color: AppStyles.primary, size: 22)),
            const SizedBox(width: 16),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: AppStyles.textPrimary, fontSize: 16)), Text(desc, style: const TextStyle(fontSize: 12, color: AppStyles.textSecondary))])),
            const Icon(LucideIcons.chevron_right, color: Color(0xFFCBD5E1), size: 18),
          ],
        ),
      ),
    );
  }
}

class NotificacionesScreen extends StatefulWidget {
  const NotificacionesScreen({super.key});

  @override
  State<NotificacionesScreen> createState() => _NotificacionesScreenState();
}

class _NotificacionesScreenState extends State<NotificacionesScreen> {
  bool _avisos = true;
  bool _nuevos = false;
  bool _reportes = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(LucideIcons.arrow_left, color: AppStyles.primary), onPressed: () => Navigator.pop(context)),
        title: const Text('Notificaciones', style: TextStyle(color: AppStyles.textPrimary, fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text('PREFERENCIAS', style: AppStyles.labelStyle),
          const SizedBox(height: 16),
          _switch('Avisos de Pago', 'Recibe alertas 3 días antes del vencimiento', _avisos, (v) => setState(() => _avisos = v)),
          _switch('Nuevos Clientes', 'Notificar cuando se registra una empresa', _nuevos, (v) => setState(() => _nuevos = v)),
          _switch('Reportes Mensuales', 'Resumen de ventas y cobros', _reportes, (v) => setState(() => _reportes = v)),
        ],
      ),
    );
  }

  Widget _switch(String title, String desc, bool val, Function(bool) onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: AppStyles.cardDecoration.copyWith(borderRadius: BorderRadius.circular(24)),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: AppStyles.textPrimary, fontSize: 16)),
                const SizedBox(height: 4),
                Text(desc, style: const TextStyle(fontSize: 12, color: AppStyles.textSecondary)),
              ],
            ),
          ),
          Switch(value: val, onChanged: onChanged, activeColor: AppStyles.primary),
        ],
      ),
    );
  }
}
