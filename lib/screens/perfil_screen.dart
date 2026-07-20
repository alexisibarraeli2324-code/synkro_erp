import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import '../theme/app_styles.dart';
import '../components/menu_option.dart';
import 'placeholder_screens.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  void _showLogoutModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (c) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
        child: Container(
          padding: const EdgeInsets.all(40),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(40),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(color: Color(0xFFFEF2F2), shape: BoxShape.circle),
                child: const Icon(LucideIcons.log_out, size: 48, color: Color(0xFFEF4444)),
              ),
              const SizedBox(height: 24),
              const Text('¿Ya te vas?', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Color(0xFF1E293B))),
              const SizedBox(height: 12),
              const Text(
                'Estás a punto de cerrar sesión. Tus datos seguirán seguros.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF64748B), fontSize: 16, fontWeight: FontWeight.w500, height: 1.5),
              ),
              const SizedBox(height: 40),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(c),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF1F5F9),
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      ),
                      child: const Text('Cancelar', style: TextStyle(color: Color(0xFF64748B), fontWeight: FontWeight.w900)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/', (r) => false),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFEF4444),
                        elevation: 8,
                        shadowColor: const Color(0xFFEF4444).withOpacity(0.3),
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      ),
                      child: const Text('Salir', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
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
        title: const Text('Mi Perfil', style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w900, fontSize: 24)),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 24, top: 8, bottom: 8),
            decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(LucideIcons.settings, color: AppStyles.primary, size: 22)
            )
          )
        ]
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            const Text('INFORMACIÓN DE CUENTA', style: AppStyles.labelStyle),
            const SizedBox(height: 16),
            Container(
              width: double.infinity, padding: const EdgeInsets.all(40),
              decoration: AppStyles.cardDecoration.copyWith(borderRadius: BorderRadius.circular(40)),
              child: Column(
                children: [
                  Container(
                    width: 110, height: 110,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEEF2FF),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                      boxShadow: [BoxShadow(color: AppStyles.primary.withOpacity(0.15), blurRadius: 12, offset: const Offset(0, 6))]
                    ),
                    child: const Icon(LucideIcons.user, size: 60, color: AppStyles.primary)
                  ),
                  const SizedBox(height: 24),
                  const Text('Uriel Cambron Hernandez', textAlign: TextAlign.center, style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Color(0xFF1E293B))),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(color: const Color(0xFFEEF2FF), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFDBEAFE))),
                    child: const Text('ADMINISTRADOR SENIOR', style: TextStyle(color: AppStyles.primary, fontWeight: FontWeight.w900, fontSize: 10, letterSpacing: 1))
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            MenuOption(
              icon: LucideIcons.user,
              title: 'Datos Personales',
              desc: 'Gestiona tu información de contacto',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const DatosPersonalesScreen()))
            ),
            MenuOption(
              icon: LucideIcons.shield,
              title: 'Seguridad y Acceso',
              desc: 'Contraseña y biometría',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const SeguridadScreen()))
            ),
            MenuOption(
              icon: LucideIcons.bell,
              title: 'Notificaciones',
              desc: 'Configura tus avisos de pago',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const NotificacionesScreen()))
            ),
            const SizedBox(height: 32),
            InkWell(
              onTap: () => _showLogoutModal(context),
              child: Container(
                width: double.infinity, padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF2F2),
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(color: const Color(0xFFFEE2E2)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(LucideIcons.log_out, color: Color(0xFFEF4444), size: 22),
                    SizedBox(width: 12),
                    Text('CERRAR SESIÓN', style: TextStyle(color: Color(0xFFEF4444), fontWeight: FontWeight.w900, fontSize: 18))
                  ]
                )
              ),
            ),
            const SizedBox(height: 120),
          ],
        ),
      ),
    );
  }
}
