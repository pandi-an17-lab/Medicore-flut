import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // ── Colors ──────────────────────────────────────────
  static const Color teal       = Color(0xFF0FFCBE);
  static const Color tealDim    = Color(0x260FFCBE);
  static const Color violet     = Color(0xFF7C3AED);
  static const Color violetDim  = Color(0x337C3AED);
  static const Color rose       = Color(0xFFF472B6);
  static const Color roseDim    = Color(0x26F472B6);
  static const Color bgDeep     = Color(0xFF050B18);
  static const Color bgCard     = Color(0xFF0A1628);
  static const Color surface    = Color(0x0AFFFFFF);
  static const Color surface2   = Color(0x14FFFFFF);
  static const Color border     = Color(0x14FFFFFF);
  static const Color borderTeal = Color(0x4D0FFCBE);
  static const Color textPrimary= Color(0xFFF0F6FF);
  static const Color textMuted  = Color(0x80F0F6FF);
  static const Color success    = Color(0xFF10B981);
  static const Color warning    = Color(0xFFF59E0B);
  static const Color error      = Color(0xFFEF4444);

  // ── Gradients ────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [teal, Color(0xFF00C9A7), violet],
  );

  static const LinearGradient bgGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [bgDeep, bgCard],
  );

  static const LinearGradient tealViolet = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [teal, violet],
  );

  // ── Text Styles ──────────────────────────────────────
  static TextStyle heading1(BuildContext ctx) => GoogleFonts.outfit(
    fontSize: 28, fontWeight: FontWeight.w800, color: textPrimary,
  );
  static TextStyle heading2(BuildContext ctx) => GoogleFonts.outfit(
    fontSize: 22, fontWeight: FontWeight.w700, color: textPrimary,
  );
  static TextStyle heading3(BuildContext ctx) => GoogleFonts.outfit(
    fontSize: 18, fontWeight: FontWeight.w600, color: textPrimary,
  );
  static TextStyle body(BuildContext ctx) => GoogleFonts.inter(
    fontSize: 14, fontWeight: FontWeight.w400, color: textPrimary,
  );
  static TextStyle bodyMuted(BuildContext ctx) => GoogleFonts.inter(
    fontSize: 13, fontWeight: FontWeight.w400, color: textMuted,
  );
  static TextStyle label(BuildContext ctx) => GoogleFonts.inter(
    fontSize: 11, fontWeight: FontWeight.w600, color: textMuted,
    letterSpacing: 0.8,
  );

  // ── Theme Data ───────────────────────────────────────
  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: bgDeep,
    colorScheme: const ColorScheme.dark(
      primary: teal,
      secondary: violet,
      surface: bgCard,
    ),
    textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: IconThemeData(color: textPrimary),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: teal, width: 1.5),
      ),
      labelStyle: const TextStyle(color: textMuted),
      hintStyle: const TextStyle(color: textMuted),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: teal,
        foregroundColor: bgDeep,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        padding: const EdgeInsets.symmetric(vertical: 16),
        textStyle: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w700),
      ),
    ),
  );
}
