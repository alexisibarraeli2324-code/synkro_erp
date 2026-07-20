import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/empresa.dart';
import '../theme/app_styles.dart';

class GestionScreen extends StatefulWidget {
  final Empresa empresa;
  final Function(Empresa) onUpdate;
  const GestionScreen({super.key, required this.empresa, required this.onUpdate});

  @override
  State<GestionScreen> createState() => _GestionScreenState();
}

class _GestionScreenState extends State<GestionScreen> {
  late Empresa _current;
  final TextEditingController _monto = TextEditingController();

  @override
  void initState() {
    super.initState();
    _current = widget.empresa;
  }

  void _setStatus(String st) {
    setState(() => _current = _current.copyWith(estado: st));
    widget.onUpdate(_current);
  }

  Future<void> _abrirWhatsApp() async {
    if (_current.telefono.isEmpty) {
      showDialog(
        context: context,
        builder: (c) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          title: const Text('Error', style: TextStyle(fontWeight: FontWeight.w900)),
          content: const Text('No hay un número de teléfono registrado.', style: TextStyle(fontWeight: FontWeight.w500)),
          actions: [TextButton(onPressed: () => Navigator.pop(c), child: const Text('OK', style: TextStyle(fontWeight: FontWeight.w900, color: AppStyles.primary)))]
        )
      );
      return;
    }
    final String tel = _current.telefono.replaceAll(RegExp(r'\D'), '');
    final String mensaje = "Hola *${_current.nombre}*, te saluda el *Ing. Uriel* de *SynkroERP*. 👨‍💻\n\nTe contacto para informarte que tu pago está próximo a vencer. Por favor, asegúrate de realizarlo a tiempo para seguir disfrutando de nuestros servicios.\n\n¡Quedo a tus órdenes!";
    final Uri url = Uri.parse("whatsapp://send?phone=$tel&text=${Uri.encodeComponent(mensaje)}");
    final Uri fallbackUrl = Uri.parse("https://wa.me/$tel?text=${Uri.encodeComponent(mensaje)}");
    
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else if (await canLaunchUrl(fallbackUrl)) {
      await launchUrl(fallbackUrl, mode: LaunchMode.externalApplication);
    }
  }

  void _showHistorial() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.8,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
        ),
        padding: const EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Historial de Pagos', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Color(0xFF1E293B))),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(LucideIcons.x, color: Color(0xFF64748B)),
                )
              ],
            ),
            const SizedBox(height: 24),
            Expanded(
              child: _current.pagos.isEmpty
                ? const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(LucideIcons.receipt_text, size: 60, color: Color(0xFFCBD5E1)), SizedBox(height: 16), Text('Sin pagos registrados', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold))]))
                : ListView.builder(
                    itemCount: _current.pagos.length,
                    itemBuilder: (context, i) {
                      final p = _current.pagos.reversed.toList()[i];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0xFFF1F5F9))),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('\$${double.tryParse(p['monto'].toString())?.toStringAsFixed(2) ?? p['monto']}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Color(0xFF1E293B))),
                                Text(p['motivo'] ?? 'Pago Suscripción', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Color(0xFF94A3B8), letterSpacing: 0.5)),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(p['fecha'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF64748B))),
                                if (p['hora'] != null) Text(p['hora'], style: const TextStyle(fontSize: 10, color: Color(0xFF94A3B8))),
                              ],
                            )
                          ],
                        ),
                      );
                    },
                  ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double total = _current.pagos.fold(0.0, (s, i) => s + (double.tryParse(i['monto'].toString()) ?? 0.0));

    return Scaffold(
      backgroundColor: AppStyles.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(LucideIcons.arrow_left, color: AppStyles.primary), onPressed: () => Navigator.pop(context)),
        title: const Text('Gestión de Empresa', style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w900, fontSize: 18)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Column(children: [ClipRRect(borderRadius: BorderRadius.circular(30), child: Image.network(_current.logo, width: 100, height: 100, fit: BoxFit.cover, errorBuilder: (c,e,s) => const Icon(LucideIcons.building_2, size: 100, color: Color(0xFFBFDBFE)))), const SizedBox(height: 16), Text(_current.nombre, textAlign: TextAlign.center, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: AppStyles.textPrimary)), const SizedBox(height: 8), if (_current.proximoPago.isNotEmpty) Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6), decoration: BoxDecoration(color: const Color(0xFFEEF2FF), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFDBEAFE))), child: Text('Vence el: ${DateFormat('dd/MM/yyyy').format(DateTime.tryParse(_current.proximoPago) ?? DateTime.now())}', style: const TextStyle(color: AppStyles.primary, fontWeight: FontWeight.w900, fontSize: 11)))]),
            const SizedBox(height: 32),
            if (_current.estado == 'Pago Pendiente') Container(margin: const EdgeInsets.only(bottom: 24), padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: const Color(0xFFFFFBEB), borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0xFFFEF3C7))), child: const Row(children: [Icon(LucideIcons.circle_alert, color: Color(0xFFD97706)), const SizedBox(width: 12), Expanded(child: Text('Esta empresa no se ha contactado con el dueño y no se sabe si va a seguir pagando o no.', style: TextStyle(color: Color(0xFF92400E), fontWeight: FontWeight.w500, fontSize: 13)) )])),
            if (_current.estado == 'Inactivo') Container(margin: const EdgeInsets.only(bottom: 24), padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: const Color(0xFFFEF2F2), borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0xFFFEE2E2))), child: const Row(children: [Icon(LucideIcons.circle_alert, color: AppStyles.danger), const SizedBox(width: 12), Expanded(child: Text('Esta empresa tiene un pago pendiente. El servicio se suspenderá automáticamente en 24h.', style: TextStyle(color: Color(0xFF991B1B), fontWeight: FontWeight.w500, fontSize: 13)) )])),
            Row(children: [_btn('Habilitar', LucideIcons.circle_check, AppStyles.primary, 'Activo'), const SizedBox(width: 12), _btn('Pendiente', LucideIcons.circle_alert, const Color(0xFFD97706), 'Pago Pendiente'), const SizedBox(width: 12), _btn('Inactivo', LucideIcons.circle_x, AppStyles.danger, 'Inactivo')]),
            const SizedBox(height: 32),
            Container(padding: const EdgeInsets.all(24), decoration: AppStyles.cardDecoration.copyWith(borderRadius: BorderRadius.circular(35)), child: Column(children: [const Text('REGISTRAR NUEVO PAGO', style: TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF94A3B8), fontSize: 10, letterSpacing: 1.5)), const SizedBox(height: 20), Container(decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))), child: TextField(controller: _monto, keyboardType: TextInputType.number, decoration: const InputDecoration(prefixIcon: Icon(LucideIcons.dollar_sign, size: 18, color: Color(0xFF94A3B8)), hintText: 'Ingresa el Monto', border: InputBorder.none, contentPadding: EdgeInsets.symmetric(vertical: 18)))), const SizedBox(height: 20), SizedBox(width: double.infinity, height: 60, child: ElevatedButton(onPressed: () { if (_monto.text.isEmpty) return; final ahora = DateTime.now(); final prox = DateTime(ahora.year, ahora.month + 1, ahora.day); final p = {'fecha': DateFormat('dd/MM/yyyy').format(ahora), 'hora': DateFormat('HH:mm').format(ahora), 'monto': _monto.text, 'motivo': 'Pago Suscripción', 'timestamp': ahora.millisecondsSinceEpoch, 'proximoVencimiento': DateFormat('dd/MM/yyyy').format(prox)}; setState(() { _current = _current.copyWith(pagos: [..._current.pagos, p], estado: 'Activo', proximoPago: prox.toIso8601String()); _monto.clear(); }); widget.onUpdate(_current); showDialog(context: context, builder: (c) => AlertDialog(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)), title: const Text('Éxito', style: TextStyle(fontWeight: FontWeight.w900)), content: const Text('Pago registrado y actividad enviada al Dashboard.', style: TextStyle(fontWeight: FontWeight.w500)), actions: [TextButton(onPressed: () => Navigator.pop(c), child: const Text('OK', style: TextStyle(fontWeight: FontWeight.w900, color: AppStyles.primary)))])); }, style: ElevatedButton.styleFrom(backgroundColor: AppStyles.primary, elevation: 8, shadowColor: AppStyles.primary.withOpacity(0.3), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))), child: const Text('Guardar y Activar', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16))))])),
            const SizedBox(height: 24),
            Container(padding: const EdgeInsets.all(32), decoration: AppStyles.cardDecoration.copyWith(borderRadius: BorderRadius.circular(40)), child: Column(children: [const Text('INGRESOS TOTALES', style: TextStyle(color: AppStyles.textMuted, fontWeight: FontWeight.w900, fontSize: 10, letterSpacing: 1)), const SizedBox(height: 8), Text('\$${total.toStringAsFixed(0)}', style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: AppStyles.textPrimary)), const SizedBox(height: 24), GestureDetector(onTap: _showHistorial, child: Container(width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 20), decoration: BoxDecoration(color: const Color(0xFFEEF2FF), borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0xFFDBEAFE))), child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(LucideIcons.receipt_text, color: AppStyles.primary, size: 20), SizedBox(width: 8), Text('Historial de Pagos', style: TextStyle(color: AppStyles.primary, fontWeight: FontWeight.w900))])))])),
            const SizedBox(height: 24),
            GestureDetector(onTap: _abrirWhatsApp, child: Container(width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 20), decoration: BoxDecoration(color: const Color(0xFF22C55E), borderRadius: BorderRadius.circular(28), boxShadow: [BoxShadow(color: const Color(0xFF22C55E).withOpacity(0.2), blurRadius: 15, offset: const Offset(0, 8))]), child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(LucideIcons.message_circle, color: Colors.white), SizedBox(width: 12), Text('Enviar Recordatorio', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18))]))),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _btn(String label, IconData icon, Color color, String st) {
    bool active = _current.estado == st;
    return Expanded(child: GestureDetector(onTap: () => _setStatus(st), child: Container(padding: const EdgeInsets.symmetric(vertical: 16), decoration: BoxDecoration(color: active ? color : Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: active ? color : const Color(0xFFE2E8F0)), boxShadow: active ? [BoxShadow(color: color.withOpacity(0.2), blurRadius: 10)] : []), child: Column(children: [Icon(icon, color: active ? Colors.white : color, size: 20), const SizedBox(height: 8), Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: active ? Colors.white : const Color(0xFF64748B)))]))));
  }
}
