import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'prayer_period.dart';
import 'sakeenah_palette.dart';

class SakeenahTheme {
  static ThemeData buildForPeriod(PrayerPeriod period) {
    final palette = SakeenahPalette.forPeriod(period);
    final brightness = period.isDark ? Brightness.dark : Brightness.light;
    final baseTextTheme = GoogleFonts.ibmPlexSansArabicTextTheme(
      brightness == Brightness.dark
          ? ThemeData.dark().textTheme
          : ThemeData.light().textTheme,
    );

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: palette.primary,
      onPrimary: Colors.white,
      secondary: palette.accent,
      onSecondary: Colors.white,
      error: const Color(0xFFB85450),
      onError: Colors.white,
      surface: palette.surface,
      onSurface: palette.textPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: palette.background,
      extensions: [palette],
      textTheme: baseTextTheme.apply(
        bodyColor: palette.textPrimary,
        displayColor: palette.textPrimary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: palette.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        foregroundColor: palette.textPrimary,
        titleTextStyle: GoogleFonts.ibmPlexSansArabic(
          fontSize: 19,
          fontWeight: FontWeight.w600,
          color: palette.textPrimary,
        ),
      ),
      cardTheme: CardThemeData(
        color: palette.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: palette.border, width: 1),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: palette.border,
        thickness: 1,
      ),
    );
  }

  static TextStyle quranTextStyle({
    required double fontSize,
    required Color color,
    double height = 2.05,
  }) {
    return GoogleFonts.amiri(
      fontSize: fontSize,
      height: height,
      color: color,
      fontWeight: FontWeight.w400,
    );
  }
}
