import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import '../models/empresa.dart';
import '../theme/app_styles.dart';

class AnadirClienteScreen extends StatefulWidget {
  final Function(Empresa) onAgregar;
  const AnadirClienteScreen({super.key, required this.onAgregar});
  @override
  State<AnadirClienteScreen> createState() => _AnadirClienteScreenState();
}

class _AnadirClienteScreenState extends State<AnadirClienteScreen> {
  int paso = 1;
  final TextEditingController _n = TextEditingController();
  final TextEditingController _r = TextEditingController();
  final TextEditingController _t = TextEditingController();
  final TextEditingController _c = TextEditingController();
  final TextEditingController _l = TextEditingController(text: 'https://cdn-icons-png.flaticon.com/128/3135/3135715.png');
  final TextEditingController _d = TextEditingController(text: '1');
  final TextEditingController _p = TextEditingController(text: 'Básico');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrow_left, color: AppStyles.primary),
          onPressed: () { if(paso > 1) setState(() => paso = 1); else Navigator.pop(context); }
        ),
        title: Text(paso == 1 ? 'Nuevo Cliente' : 'Finalizar', style: const TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w900, fontSize: 22)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('PROGRESO DEL REGISTRO', style: TextStyle(color: AppStyles.primary, fontWeight: FontWeight.w900, fontSize: 10, letterSpacing: 1.5)),
                    Text('Paso $paso de 2', style: const TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold, fontSize: 12)),
                  ],
                ),
                const Icon(LucideIcons.sparkles, color: AppStyles.primary, size: 20),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: paso / 2,
                backgroundColor: const Color(0xFFF1F5F9),
                valueColor: const AlwaysStoppedAnimation(AppStyles.primary),
                minHeight: 12
              ),
            ),
            const SizedBox(height: 32),
            if (paso == 1) ...[
              const Text('Información\nGeneral', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Color(0xFF1E293B), height: 1.2)),
              const Text('Completa los datos básicos del negocio.', style: TextStyle(color: Color(0xFF94A3B8), fontSize: 14, fontWeight: FontWeight.w500)),
              const SizedBox(height: 32),
              _in('NOMBRE DE LA EMPRESA', 'Ej. Tech Solutions S.A.', _n, LucideIcons.building_2),
              _in('REPRESENTANTE', 'Nombre del dueño o encargado', _r, LucideIcons.user),
              _in('TELÉFONO DE CONTACTO', '+52...', _t, LucideIcons.phone),
              _in('CORREO ELECTRÓNICO', 'contacto@empresa.com', _c, LucideIcons.mail),
              const SizedBox(height: 20),
              _btn('Siguiente Paso', LucideIcons.circle_check, () => setState(() => paso = 2)),
            ] else ...[
              const Text('Perfil y\nConfiguración', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Color(0xFF1E293B), height: 1.2)),
              const Text('Personaliza el logo y los detalles de pago.', style: TextStyle(color: Color(0xFF94A3B8), fontSize: 14, fontWeight: FontWeight.w500)),
              const SizedBox(height: 32),
              Center(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(40), border: Border.all(color: const Color(0xFFF1F5F9)), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)]),
                      child: Stack(
                        children: [
                          ClipRRect(borderRadius: BorderRadius.circular(32), child: Image.network(_l.text, width: 120, height: 120, fit: BoxFit.cover, errorBuilder: (c,e,s) => const Icon(LucideIcons.building, size: 80, color: Color(0xFFCBD5E1)))),
                          Positioned(bottom: 0, right: 0, child: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: AppStyles.primary, borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white, width: 3)), child: const Icon(LucideIcons.sparkles, color: Colors.white, size: 14))),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text('VISTA PREVIA DEL LOGO', style: TextStyle(color: Color(0xFF94A3B8), fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              _in('URL DEL LOGO (PEGAR LINK)', 'https://ejemplo.com/logo.png', _l, LucideIcons.link, onChanged: (v) => setState((){})),
              _in('DÍA DE PAGO (CADA MES)', 'Ej. 1', _d, LucideIcons.calendar),
              _in('PLAN O CATEGORÍA', 'Ej. Premium / Básico', _p, LucideIcons.package),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: const Color(0xFFF0FDF4), borderRadius: BorderRadius.circular(28), border: Border.all(color: const Color(0xFFDCFCE7))),
                child: const Row(
                  children: [
                    Icon(LucideIcons.circle_check, color: Color(0xFF16A34A), size: 20),
                    SizedBox(width: 12),
                    Expanded(child: Text('¡Todo listo! Revisa que los datos sean correctos antes de guardar.', style: TextStyle(color: Color(0xFF166534), fontWeight: FontWeight.bold, fontSize: 12))),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              _btn('Guardar Empresa', LucideIcons.building_2, () {
                if (_n.text.isEmpty || _t.text.isEmpty) {
                  showDialog(
                    context: context,
                    builder: (c) => AlertDialog(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                      title: const Text('Campos obligatorios', style: TextStyle(fontWeight: FontWeight.w900)),
                      content: const Text('Por favor ingresa el nombre y el teléfono.', style: TextStyle(fontWeight: FontWeight.w500)),
                      actions: [TextButton(onPressed: () => Navigator.pop(c), child: const Text('OK', style: TextStyle(fontWeight: FontWeight.w900, color: AppStyles.primary)))]
                    )
                  );
                  return;
                }

                final e = Empresa(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  nombre: _n.text,
                  representante: _r.text,
                  telefono: _t.text,
                  correo: _c.text,
                  categoria: _p.text,
                  estado: 'Activo',
                  logo: _l.text,
                  proximoPago: DateTime.now().toIso8601String(),
                  pagos: []
                );
                widget.onAgregar(e);
                showDialog(
                  context: context,
                  builder: (c) => AlertDialog(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                    title: const Text('¡Éxito!', style: TextStyle(fontWeight: FontWeight.w900)),
                    content: const Text('Empresa guardada correctamente.', style: TextStyle(fontWeight: FontWeight.w500)),
                    actions: [TextButton(onPressed: () => Navigator.pop(c), child: const Text('OK', style: TextStyle(fontWeight: FontWeight.w900, color: AppStyles.primary)))]
                  )
                );
              }),
            ],
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _btn(String t, IconData i, VoidCallback onPress) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: onPress,
        style: ElevatedButton.styleFrom(backgroundColor: AppStyles.primary, elevation: 8, shadowColor: AppStyles.primary.withOpacity(0.3), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24))),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text(t.toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 1)), const SizedBox(width: 10), Icon(i, color: Colors.white, size: 20)])
      )
    );
  }

  Widget _in(String l, String h, TextEditingController c, IconData i, {Function(String)? onChanged}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Color(0xFF94A3B8), letterSpacing: 1.5)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFF1F5F9))),
            child: TextField(
              controller: c,
              onChanged: onChanged,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              decoration: InputDecoration(hintText: h, hintStyle: const TextStyle(color: Color(0xFFCBD5E1), fontWeight: FontWeight.w500), icon: Icon(i, size: 18, color: Color(0xFF94A3B8)), border: InputBorder.none, contentPadding: const EdgeInsets.symmetric(vertical: 18)),
            ),
          )
        ]
      )
    );
  }
}
