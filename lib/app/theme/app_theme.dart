import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF6C63FF), // Vibrant Indigo
        primary: const Color(0xFF6C63FF),
        secondary: const Color(0xFF00BFA6), // Teal accent
        surface: Colors.white,
        surfaceContainerHighest: const Color(0xFFF3F4F6),
        background: const Color(0xFFF8F9FA),
      ),
      scaffoldBackgroundColor: const Color(0xFFF8F9FA),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Color(0xFF2D3748), // Dark Gray
        titleTextStyle: TextStyle(
          color: Color(0xFF2D3748),
          fontSize: 22,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 8,
        shadowColor: const Color(0xFF6C63FF).withOpacity(0.15),
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF6C63FF),
          foregroundColor: Colors.white,
          elevation: 4,
          shadowColor: const Color(0xFF6C63FF).withOpacity(0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(color: Color(0xFF2D3748), fontWeight: FontWeight.bold),
        titleLarge: TextStyle(color: Color(0xFF2D3748), fontWeight: FontWeight.bold),
        titleMedium: TextStyle(color: Color(0xFF4A5568), fontWeight: FontWeight.w600),
        bodyMedium: TextStyle(color: Color(0xFF718096)),
      ),
    );
  }
}
