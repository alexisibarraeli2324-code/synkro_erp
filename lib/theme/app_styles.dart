import 'package:flutter/material.dart';

class AppStyles {
  // Paleta Royal Blue #4169E1 (Sync con React Native)
  static const Color primary = Color(0xFF4169E1);
  static const Color accent = Color(0xFF4169E1);
  static const Color secondary = Color(0xFF1E293B);
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Colors.white;

  // Colores de Texto Slate
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textMuted = Color(0xFF94A3B8);
  static const Color textLight = Color(0xFFCBD5E1);

  // Colores Semánticos Premium
  static const Color success = Color(0xFF16A34A);
  static const Color danger = Color(0xFFEF4444);
  static const Color warning = Color(0xFFD97706);
  static const Color info = Color(0xFF4169E1);

  // Sombras Pro
  static final List<BoxShadow> shadow = [
    BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 10))
  ];

  static final List<BoxShadow> cardShadow = [
    BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15, offset: const Offset(0, 2))
  ];

  static final List<BoxShadow> softShadow = [
    BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15, offset: const Offset(0, 5))
  ];

  // Decoraciones
  static final BoxDecoration cardDecoration = BoxDecoration(
    color: surface,
    borderRadius: BorderRadius.circular(24),
    border: Border.all(color: const Color(0xFFE2E8F0)),
    boxShadow: shadow,
  );

  static final BoxDecoration loginCardDecoration = BoxDecoration(
    color: surface,
    borderRadius: BorderRadius.circular(32),
    border: Border.all(color: const Color(0xFFF1F5F9)),
    boxShadow: cardShadow,
  );

  static final BoxDecoration premiumCardDecoration = BoxDecoration(
    color: surface,
    borderRadius: BorderRadius.circular(40),
    border: Border.all(color: const Color(0xFFF1F5F9)),
    boxShadow: shadow,
  );

  // Tipografía
  static const TextStyle titleStyle = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w900,
    color: textPrimary,
    letterSpacing: -0.8,
  );

  static const TextStyle labelStyle = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w900,
    color: textMuted,
    letterSpacing: 1.5,
  );

  // Inputs
  static InputDecoration input(String hint, IconData icon) => InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(color: textMuted, fontSize: 14),
    prefixIcon: Icon(icon, size: 18, color: primary),
    filled: true,
    fillColor: const Color(0xFFF8FAFC),
    contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
    ),
  );
}
