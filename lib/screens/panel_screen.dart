import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:intl/intl.dart';
import '../models/empresa.dart';
import '../theme/app_styles.dart';

class PanelScreen extends StatelessWidget {
  final List<Empresa> listaEmpresas;
  const PanelScreen({super.key, required this.listaEmpresas});

  @override
  Widget build(BuildContext context) {
    final hoy = DateTime.now();

    // Contadores
    int total = listaEmpresas.length;
    int activas = listaEmpresas.where((e) => e.estado == 'Activo').length;
    int pendientes = listaEmpresas.where((e) => e.estado == 'Pago Pendiente').length;
    int inactivas = listaEmpresas.where((e) => e.estado == 'Inactivo').length;

    // Próximos Vencimientos (<= 7 días)
    final urgentes = listaEmpresas.where((emp) {
      if (emp.proximoPago.isEmpty || emp.estado != 'Activo') return false;
      final vencimiento = DateTime.tryParse(emp.proximoPago) ?? hoy;
      final diff = vencimiento.difference(hoy).inDays;
      return diff <= 7;
    }).toList();

    // Actividad Reciente (últimos 3 días)
    final tresDiasAtras = hoy.subtract(const Duration(days: 3));
    List<Map<String, dynamic>> actividad = [];
    for (var emp in listaEmpresas) {
      for (var pago in emp.pagos) {
        final timestamp = pago['timestamp'] ?? 0;
        final fechaPago = DateTime.fromMillisecondsSinceEpoch(timestamp);
        if (fechaPago.isAfter(tresDiasAtras)) {
          actividad.add({
            'empresa': emp.nombre,
            'logo': emp.logo,
            'monto': pago['monto'],
            'fechaPago': pago['fecha'],
            'fechaVence': pago['proximoVencimiento'] ?? 'N/A',
            'timestamp': timestamp,
          });
        }
      }
    }
    actividad.sort((a, b) => b['timestamp'].compareTo(a['timestamp']));

    return Scaffold(
      backgroundColor: AppStyles.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("Dashboard", style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w900, fontSize: 24)),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
            child: const Icon(LucideIcons.bell, color: AppStyles.primary, size: 20),
          )
        ]
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // StatBoxes
            Padding(
              padding: const EdgeInsets.all(24),
              child: Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _stat('EMPRESAS', total.toString(), AppStyles.primary, LucideIcons.building_2),
                  _stat('ACTIVAS', activas.toString(), const Color(0xFF16A34A), LucideIcons.circle_check),
                  _stat('PENDIENTES', pendientes.toString(), const Color(0xFFD97706), LucideIcons.circle_alert),
                  _stat('INACTIVAS', inactivas.toString(), const Color(0xFFEF4444), LucideIcons.circle_x),
                ],
              ),
            ),

            // Próximos Vencimientos
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: AppStyles.cardDecoration.copyWith(borderRadius: BorderRadius.circular(35)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Próximos Vencimientos", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Color(0xFF1E293B))),
                        Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: const Color(0xFFFEF2F2), borderRadius: BorderRadius.circular(20)), child: const Text("URGENTE", style: TextStyle(color: Color(0xFFEF4444), fontSize: 9, fontWeight: FontWeight.w900))),
                      ],
                    ),
                    const SizedBox(height: 20),
                    if (urgentes.isEmpty)
                      const Center(child: Padding(padding: EdgeInsets.all(20), child: Text("Todo al día", style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold))))
                    else
                      ...urgentes.map((emp) {
                        final vencimiento = DateTime.tryParse(emp.proximoPago) ?? hoy;
                        final diff = vencimiento.difference(hoy).inDays;
                        return Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFFF1F5F9)))),
                          child: Row(
                            children: [
                              ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.network(emp.logo, width: 44, height: 44, fit: BoxFit.cover, errorBuilder: (c,e,s) => const Icon(LucideIcons.building, size: 24))),
                              const SizedBox(width: 12),
                              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(emp.nombre, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)), Text("Vence: ${DateFormat('dd/MM/yyyy').format(vencimiento)}", style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 10, fontWeight: FontWeight.bold))])),
                              Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: diff <= 0 ? const Color(0xFFFEF2F2) : const Color(0xFFFFFBEB), borderRadius: BorderRadius.circular(8)), child: Text(diff <= 0 ? "HOY" : "FALTAN ${diff}D", style: TextStyle(color: diff <= 0 ? const Color(0xFFEF4444) : const Color(0xFFD97706), fontWeight: FontWeight.w900, fontSize: 8))),
                            ],
                          ),
                        );
                      }).toList(),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Actividad Reciente
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: AppStyles.cardDecoration.copyWith(borderRadius: BorderRadius.circular(35)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(children: [Icon(LucideIcons.trending_up, color: AppStyles.primary, size: 20), SizedBox(width: 12), Text("Actividad Reciente", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Color(0xFF1E293B)))]),
                    const SizedBox(height: 32),
                    if (actividad.isEmpty)
                      const Center(child: Padding(padding: EdgeInsets.all(40), child: Column(children: [Icon(LucideIcons.clock, size: 32, color: Color(0xFFCBD5E1)), SizedBox(height: 12), Text("Sin actividad en los\núltimos 3 días.", textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)) ])))
                    else
                      ...actividad.asMap().entries.map((entry) {
                        int idx = entry.key;
                        var item = entry.value;
                        return IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                children: [
                                  Container(width: 50, height: 50, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFF1F5F9)), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]), padding: const EdgeInsets.all(8), child: Image.network(item['logo'], fit: BoxFit.contain, errorBuilder: (c,e,s) => const Icon(LucideIcons.building))),
                                  if (idx != actividad.length - 1) Expanded(child: Container(width: 2, color: const Color(0xFFF1F5F9), margin: const EdgeInsets.symmetric(vertical: 8))),
                                ],
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(item['empresa'], style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)), Column(crossAxisAlignment: CrossAxisAlignment.end, children: [const Text("PAGADO EL", style: TextStyle(fontSize: 7, fontWeight: FontWeight.w900, color: Color(0xFF94A3B8))), Text(item['fechaPago'], style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Color(0xFF64748B)))])]),
                                    const SizedBox(height: 12),
                                    Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0xFFF1F5F9))),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text("✅ Se renovó la suscripción con un pago de \$${double.tryParse(item['monto'].toString())?.toStringAsFixed(2) ?? item['monto']}.", style: const TextStyle(color: Color(0xFF475569), fontSize: 12, fontWeight: FontWeight.w600, height: 1.5)),
                                          const SizedBox(height: 12),
                                          const Divider(color: Color(0xFFE2E8F0)),
                                          const SizedBox(height: 8),
                                          Row(children: [Container(padding: const EdgeInsets.all(4), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(6), border: Border.all(color: const Color(0xFFF1F5F9))), child: const Icon(LucideIcons.calendar, size: 12, color: AppStyles.primary)), const SizedBox(width: 8), Text("VENCIMIENTO: ", style: TextStyle(color: Color(0xFF94A3B8), fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 0.5)), Text(item['fechaVence'], style: const TextStyle(color: AppStyles.primary, fontSize: 9, fontWeight: FontWeight.w900))]),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 32),
                                  ],
                                ),
                              )
                            ],
                          ),
                        );
                      }).toList(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stat(String l, String v, Color c, IconData i) {
    return Container(
      width: (200 - 36) / 1, // Will be constrained by Wrap
      constraints: const BoxConstraints(minWidth: 160),
      padding: const EdgeInsets.all(20),
      decoration: AppStyles.cardDecoration.copyWith(borderRadius: BorderRadius.circular(24)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Color(0xFF94A3B8), letterSpacing: 1)),
              Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: c.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Icon(i, color: c, size: 18)),
            ],
          ),
          const SizedBox(height: 8),
          Text(v, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Color(0xFF1E293B))),
        ],
      ),
    );
  }
}
