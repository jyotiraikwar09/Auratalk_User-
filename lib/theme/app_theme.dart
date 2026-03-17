// ─────────────────────────────────────────────────────────────────
//  app_theme.dart  –  Auratalk Brand Theme (coral-red + purple)
// ─────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

class AppTheme {
  // ─── Brand Colors ───────────────────────────────
  static const Color primary       = Color(0xFFFF6B6B);   // coral-red
  static const Color primaryLight  = Color(0xFFFFB3B3);
  static const Color primaryDark   = Color(0xFFE84545);
  static const Color secondary     = Color(0xFF845EC2);   // purple accent
  static const Color accent        = Color(0xFFFF9671);
  static const Color videoColor    = Color(0xFF7C4DFF);   // purple for video
  static const Color background    = Color(0xFFFFF8F8);
  static const Color surface       = Color(0xFFFFFFFF);
  static const Color textDark      = Color(0xFF1A1A2E);
  static const Color textGrey      = Color(0xFF9E9E9E);
  static const Color textLight     = Color(0xFFBDBDBD);
  static const Color success       = Color(0xFF4CAF50);
  static const Color warning       = Color(0xFFFFC107);
  static const Color cardBg        = Color(0xFFF9F9F9);
  static const Color divider       = Color(0xFFEEEEEE);
  static const Color onlineGreen   = Color(0xFF00C853);

  // ─── Gradients ──────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFFF6B6B), Color(0xFFFF8E53)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient videoGradient = LinearGradient(
    colors: [Color(0xFF7C4DFF), Color(0xFF448AFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient purpleGradient = LinearGradient(
    colors: [Color(0xFF845EC2), Color(0xFFD65DB1)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient bgGradient = LinearGradient(
    colors: [Color(0xFFFFF0F0), Color(0xFFF3E5FF)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // ─── Auratalk Logo Widget ────────────────────────
  static Widget buildLogo({double size = 36}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF6B6B), Color(0xFF845EC2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(size * 0.25),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF6B6B).withOpacity(0.35),
            blurRadius: size * 0.4,
            offset: Offset(0, size * 0.1),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Mic icon base
          Icon(
            Icons.spatial_audio_off_rounded,
            color: Colors.white.withOpacity(0.25),
            size: size * 0.65,
          ),
          // AT text
          Text(
            'AT',
            style: TextStyle(
              fontSize: size * 0.32,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  // ─── Theme ──────────────────────────────────────
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primary,
      primary: primary,
      secondary: secondary,
      surface: surface,
    ),
    scaffoldBackgroundColor: background,
    fontFamily: 'Roboto',
    textTheme: const TextTheme(
      displayLarge:   TextStyle(fontSize: 32, fontWeight: FontWeight.w700, color: textDark),
      displayMedium:  TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: textDark),
      displaySmall:   TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: textDark),
      headlineMedium: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: textDark),
      headlineSmall:  TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: textDark),
      titleLarge:     TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: textDark),
      titleMedium:    TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: textDark),
      bodyLarge:      TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: textDark),
      bodyMedium:     TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: textDark),
      bodySmall:      TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: textGrey),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        minimumSize: const Size(double.infinity, 56),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        elevation: 0,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: divider),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: divider),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: primary, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: textDark,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontSize: 18, fontWeight: FontWeight.w600, color: textDark,
      ),
    ),
    cardTheme: CardThemeData(
      color: surface,
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );
}
