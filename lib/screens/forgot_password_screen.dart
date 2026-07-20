import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import '../theme/app_styles.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();
  bool _loading = false;

  Future<void> _handleRecover() async {
    if (_emailController.text.isEmpty) {
      showDialog(
        context: context,
        builder: (c) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          title: const Text('Error', style: TextStyle(fontWeight: FontWeight.w900)),
          content: const Text('Por favor ingresa un correo.', style: TextStyle(fontWeight: FontWeight.w500)),
          actions: [TextButton(onPressed: () => Navigator.pop(c), child: const Text('OK', style: TextStyle(fontWeight: FontWeight.w900, color: AppStyles.primary)))]
        )
      );
      return;
    }

    setState(() => _loading = true);
    
    // Simulando llamada a API como en React Native
    await Future.delayed(const Duration(seconds: 2));
    
    setState(() => _loading = false);
    
    if (mounted) {
      showDialog(
        context: context,
        builder: (c) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          title: const Text('Éxito', style: TextStyle(fontWeight: FontWeight.w900)),
          content: const Text('Se han enviado instrucciones a tu cuenta.', style: TextStyle(fontWeight: FontWeight.w500)),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(c);
                Navigator.pop(context);
              },
              child: const Text('OK', style: TextStyle(fontWeight: FontWeight.w900, color: AppStyles.primary))
            )
          ],
        )
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(LucideIcons.arrow_left, color: AppStyles.primary),
              ),
              const SizedBox(height: 24),
              const Text(
                'Recuperar cuenta',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppStyles.textPrimary),
              ),
              const SizedBox(height: 8),
              const Text(
                'Ingresa el correo o número de teléfono registrado:',
                style: TextStyle(color: AppStyles.textSecondary),
              ),
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(color: AppStyles.primary.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 5))
                  ],
                  border: Border.all(color: const Color(0xFFF1F5F9))
                ),
                child: Row(
                  children: [
                    const Icon(LucideIcons.mail, color: AppStyles.primary, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: _emailController,
                        decoration: const InputDecoration(
                          hintText: 'ejemplo@correo.com',
                          border: InputBorder.none,
                          hintStyle: TextStyle(color: AppStyles.textMuted)
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: _loading ? null : _handleRecover,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppStyles.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    elevation: 8,
                    shadowColor: AppStyles.primary.withOpacity(0.3)
                  ),
                  child: _loading 
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        'Enviar instrucciones',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
