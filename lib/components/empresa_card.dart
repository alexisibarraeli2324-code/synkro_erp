import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import '../models/empresa.dart';
import '../theme/app_styles.dart';

class EmpresaCard extends StatelessWidget {
  final Empresa empresa;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  const EmpresaCard({super.key, required this.empresa, required this.onTap, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)
        ],
      ),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                empresa.logo,
                width: 44,
                height: 44,
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => Container(
                  width: 44,
                  height: 44,
                  color: const Color(0xFFF8FAFC),
                  child: const Icon(LucideIcons.building, color: AppStyles.primary, size: 20),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(empresa.nombre, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: Color(0xFF1E293B))),
                  Text(
                    'MONTO: \$${empresa.pagos.fold(0.0, (s, i) => s + (double.tryParse(i['monto'].toString()) ?? 0.0)).toStringAsFixed(0)}',
                    style: const TextStyle(color: AppStyles.primary, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 0.5),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: empresa.estado == 'Activo' ? const Color(0xFFECFDF5) : const Color(0xFFFEF2F2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                empresa.estado.toUpperCase(),
                style: TextStyle(
                  color: empresa.estado == 'Activo' ? const Color(0xFF10B981) : const Color(0xFFEF4444),
                  fontSize: 9,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            const SizedBox(width: 12),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onDelete,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF2F2),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(LucideIcons.trash_2, size: 18, color: Color(0xFFEF4444)),
              ),
            ),
            const SizedBox(width: 8),
            const Icon(LucideIcons.chevron_right, size: 16, color: Color(0xFFCBD5E1)),
          ],
        ),
      ),
    );
  }
}
