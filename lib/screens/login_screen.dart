import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import '../theme/app_styles.dart';
import 'main_container.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obs = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            children: [
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: AppStyles.primary, borderRadius: BorderRadius.circular(24), boxShadow: [BoxShadow(color: AppStyles.primary.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 10))]),
                child: const Icon(LucideIcons.building, color: Colors.white, size: 40),
              ),
              const SizedBox(height: 24),
              const Text('Inicio de Sesión', style: TextStyle(fontSize: 42, fontWeight: FontWeight.w900, color: Color(0xFF1E293B), letterSpacing: -1.5)),
              const Text('Inicia sesión para gestionar tus clientes', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF64748B), fontSize: 16)),
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: AppStyles.cardDecoration,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('NOMBRE DE USUARIO', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Color(0xFF94A3B8), letterSpacing: 1)),
                    const SizedBox(height: 8),
                    TextField(decoration: AppStyles.input('usuario_admin', LucideIcons.user)),
                    const SizedBox(height: 20),
                    const Text('CONTRASEÑA', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Color(0xFF94A3B8), letterSpacing: 1)),
                    const SizedBox(height: 8),
                    TextField(obscureText: _obs, decoration: AppStyles.input('••••••••', LucideIcons.lock).copyWith(suffixIcon: IconButton(icon: Icon(_obs ? LucideIcons.eye : LucideIcons.eye_off, color: const Color(0xFF94A3B8), size: 18), onPressed: () => setState(() => _obs = !_obs)))),
                    const SizedBox(height: 30),
                    SizedBox(width: double.infinity, height: 60, child: ElevatedButton(onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const MainContainer())), style: ElevatedButton.styleFrom(backgroundColor: AppStyles.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))), child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('ENTRAR', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18)), SizedBox(width: 10), Icon(LucideIcons.log_in, color: Colors.white, size: 20)]))),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/forgot-password'),
                child: const Text('¿OLVIDASTE TU CONTRASEÑA?', style: TextStyle(color: AppStyles.primary, fontWeight: FontWeight.w900, fontSize: 12, letterSpacing: 1)),
              ),
              const SizedBox(height: 32),
              const Text('CONFIADO POR EMPRESAS', style: TextStyle(fontSize: 9, color: Color(0xFF94A3B8), letterSpacing: 2, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Container(
                height: 180, width: double.infinity,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(32), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10))]),
                child: ClipRRect(borderRadius: BorderRadius.circular(32), child: Image.network('https://images.unsplash.com/photo-1497366216548-37526070297c?auto=format&fit=crop&q=80&w=600', fit: BoxFit.cover)),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
