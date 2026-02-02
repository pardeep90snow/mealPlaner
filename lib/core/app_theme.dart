import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: const Color(0xFFF7F9FC),
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF22C55E),
      primary: const Color(0xFF22C55E),
    ),
    textTheme: GoogleFonts.interTextTheme().copyWith(
      headlineMedium: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
      titleLarge: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
      bodyMedium: const TextStyle(fontSize: 14, color: Colors.black54),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF22C55E),
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
  );
}
