import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BlinkrTheme {
  final ThemeData light;
  final ThemeData dark;

  const BlinkrTheme({required this.light, required this.dark});

  factory BlinkrTheme.dark() {
    final baseDark = ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF00FFFF),
        secondary: Color(0xFFB388FF),
        surface: Color(0xFF0C0F14),
        background: Color(0xFF07090D),
      ),
    );

    final textTheme = GoogleFonts.interTextTheme(baseDark.textTheme).apply(
      bodyColor: Colors.white,
      displayColor: Colors.white,
    );

    final dark = baseDark.copyWith(
      scaffoldBackgroundColor: const Color(0xFF07090D),
      textTheme: textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      dialogBackgroundColor: const Color(0x660C0F14),
      cardColor: const Color(0x66151A22),
    );

    final baseLight = ThemeData(
      brightness: Brightness.light,
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF4D9EFF),
        secondary: Color(0xFFB388FF),
        surface: Color(0xFFFFFFFF),
        background: Color(0xFFF3F6FA),
      ),
    );
    final light = baseLight.copyWith(
      textTheme: GoogleFonts.interTextTheme(baseLight.textTheme),
    );

    return BlinkrTheme(light: light, dark: dark);
  }
}

