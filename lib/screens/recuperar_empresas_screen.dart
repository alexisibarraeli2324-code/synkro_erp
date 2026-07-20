import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import '../models/empresa.dart';
import '../theme/app_styles.dart';

class RecuperarEmpresasScreen extends StatelessWidget {
  final List<Empresa> eliminadas;
  final Function(Empresa) onRestaurar;
  final VoidCallback onVaciar;
  const RecuperarEmpresasScreen({super.key, required this.eliminadas, required this.onRestaurar, required this.onVaciar});

  void _confirmarVaciar(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: const Text('Vaciar Papelera', style: TextStyle(fontWeight: FontWeight.w900)),
        content: const Text('¿Estás seguro de eliminar permanentemente todas las empresas?', style: TextStyle(fontWeight: FontWeight.w500)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar', style: TextStyle(color: AppStyles.textSecondary, fontWeight: FontWeight.bold))),
          TextButton(
            onPressed: () {
              onVaciar();
              Navigator.pop(ctx);
            }, 
            child: const Text('Eliminar Todo', style: TextStyle(color: AppStyles.danger, fontWeight: FontWeight.w900))
          ),
        ],
      ),
    );
  }

  void _confirmarRestaurar(BuildContext context, Empresa empresa) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: const Text('Restaurar', style: TextStyle(fontWeight: FontWeight.w900)),
        content: Text('¿Deseas recuperar a ${empresa.nombre}?', style: const TextStyle(fontWeight: FontWeight.w500)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('No', style: TextStyle(color: AppStyles.textSecondary, fontWeight: FontWeight.bold))),
          TextButton(
            onPressed: () {
              onRestaurar(empresa);
              Navigator.pop(ctx);
            }, 
            child: const Text('Sí, Restaurar', style: TextStyle(color: Color(0xFF10B981), fontWeight: FontWeight.w900))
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
        title: const Text("Papelera", style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w900, fontSize: 24)),
        actions: [
          if (eliminadas.isNotEmpty)
            IconButton(
              icon: const Icon(LucideIcons.trash_2, color: AppStyles.danger),
              onPressed: () => _confirmarVaciar(context),
            )
        ],
      ),
      body: eliminadas.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(LucideIcons.rotate_ccw, size: 80, color: Color(0xFFE2E8F0)),
                  SizedBox(height: 24),
                  Text("La papelera está vacía", style: TextStyle(color: Color(0xFF64748B), fontSize: 18, fontWeight: FontWeight.w600)),
                  SizedBox(height: 8),
                  Text("Las empresas que elimines aparecerán aquí", style: TextStyle(color: Color(0xFF94A3B8), fontSize: 14)),
                ]
              )
            )
          : ListView.builder(
              padding: const EdgeInsets.all(24),
              itemCount: eliminadas.length,
              itemBuilder: (context, index) {
                final emp = eliminadas[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: AppStyles.cardDecoration.copyWith(borderRadius: BorderRadius.circular(24)),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(emp.logo, width: 48, height: 48, fit: BoxFit.cover, errorBuilder: (c,e,s) => Container(width: 48, height: 48, color: const Color(0xFFF1F5F9), child: const Icon(LucideIcons.building, color: Color(0xFF64748B)))),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(emp.nombre, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E293B))),
                            Text(emp.categoria, style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 12)),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => _confirmarRestaurar(context, emp),
                        icon: const Icon(LucideIcons.rotate_ccw, color: Color(0xFF10B981)),
                        tooltip: 'Restaurar',
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
