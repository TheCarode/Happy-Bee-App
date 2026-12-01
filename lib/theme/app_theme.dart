import 'package:flutter/material.dart';

/// Colores corporativos HappyBee (según Manual de Marca)
abstract class HappyBeeColors {
  static const Color amarilloHappyBee = Color(0xFFFEEF2F); // Identificador de la marca
  static const Color azulPrincipal = Color(0xFF2773BA);     // Títulos, textos destacados, elementos gráficos
  static const Color azulMedio = Color(0xFF72A4D2);         // Fondos, materiales educativos
  static const Color azulSuave = Color(0xFF98BBDE);         // Fondos, materiales educativos
  static const Color celesteClaro = Color(0xFFCFE3F6);      // Fondos, materiales educativos
  static const Color celesteMuyClaro = Color(0xFFE1EEF9);   // Fondos, materiales educativos
  static const Color azulCasiBlanco = Color(0xFFEEF5FC);    // Fondos, materiales educativos
  static const Color cremaSuave = Color(0xFFFDFAD7);        // Fondos cálidos, complementarios

  // Colores oficiales del logo de la abeja
  static const Color amarilloAbeja = Color(0xFFFCDA00);
  static const Color negroFranjas = Color(0xFF231F20);
  static const Color celesteAlas = Color(0xFFBAE4EF);
  static const Color celesteOscuroAlas = Color(0xFF6F9FAF);
  static const Color celesteTransparencia = Color(0xFFEBF4F7);
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: HappyBeeColors.azulPrincipal,
      colorScheme: const ColorScheme.light(
        primary: HappyBeeColors.azulPrincipal,
        secondary: HappyBeeColors.amarilloHappyBee,
        surface: HappyBeeColors.azulCasiBlanco,
        background: HappyBeeColors.cremaSuave,
        onPrimary: Colors.white,
        onSecondary: HappyBeeColors.negroFranjas,
        onSurface: HappyBeeColors.azulPrincipal,
        onBackground: HappyBeeColors.azulPrincipal,
      ),
      scaffoldBackgroundColor: HappyBeeColors.cremaSuave,
      appBarTheme: const AppBarTheme(
        backgroundColor: HappyBeeColors.azulPrincipal,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: HappyBeeColors.amarilloHappyBee,
          foregroundColor: HappyBeeColors.negroFranjas,
          textStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: HappyBeeColors.azulPrincipal,
          side: const BorderSide(color: HappyBeeColors.azulPrincipal),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: HappyBeeColors.azulCasiBlanco,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: HappyBeeColors.azulMedio),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: HappyBeeColors.azulMedio),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: HappyBeeColors.azulPrincipal, width: 2),
        ),
        labelStyle: TextStyle(color: HappyBeeColors.azulPrincipal),
        hintStyle: TextStyle(color: HappyBeeColors.azulMedio.withOpacity(0.7)),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: HappyBeeColors.azulPrincipal,
        ),
        titleLarge: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: HappyBeeColors.azulPrincipal,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          color: HappyBeeColors.azulPrincipal,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: HappyBeeColors.azulPrincipal,
        ),
      ),
    );
  }
}
