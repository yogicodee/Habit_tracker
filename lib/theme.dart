import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HabitTheme {
  // Colors (Warm / Aesthetic Orange Theme from the reference images)
  static const Color background = Color(0xFFF9F7F3);
  static const Color primary = Color(0xFFF28F3B); // Warm orange
  static const Color secondary = Color(0xFFF8E1C2); // Soft cream
  static const Color accent = Color(0xFFC85A17); // Darker reddish-orange for contrast
  static const Color textMain = Color(0xFF2C2C2C); // Dark gray for text
  static const Color textLight = Color(0xFF8B8B8B); // Medium gray for subtitles

  // Card Colors
  static const Color cardLight = Colors.white;
  static const Color cardYellow = Color(0xFFFFD166);
  static const Color cardGreen = Color(0xFF06D6A0);
  static const Color cardPink = Color(0xFFEF476F);

  static ThemeData get theme {
    return ThemeData(
      scaffoldBackgroundColor: background,
      primaryColor: primary,
      colorScheme: const ColorScheme.light(
        primary: primary,
        secondary: secondary,
        background: background,
        surface: cardLight,
        onPrimary: Colors.white,
        onSecondary: textMain,
        onBackground: textMain,
        onSurface: textMain,
      ),
      textTheme: GoogleFonts.outfitTextTheme().copyWith(
        displayLarge: GoogleFonts.outfit(
            fontSize: 32, fontWeight: FontWeight.bold, color: textMain),
        displayMedium: GoogleFonts.outfit(
            fontSize: 24, fontWeight: FontWeight.bold, color: textMain),
        bodyLarge: GoogleFonts.outfit(
            fontSize: 16, fontWeight: FontWeight.normal, color: textMain),
        bodyMedium: GoogleFonts.outfit(
            fontSize: 14, fontWeight: FontWeight.normal, color: textLight),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        elevation: 0,
        iconTheme: IconThemeData(color: textMain),
        titleTextStyle: TextStyle(
          color: textMain,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      cardTheme: CardThemeData(
        color: cardLight,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
    );
  }
}
