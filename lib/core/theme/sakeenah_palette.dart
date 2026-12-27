import 'package:flutter/material.dart';
import 'prayer_period.dart';

@immutable
class SakeenahPalette extends ThemeExtension<SakeenahPalette> {
  const SakeenahPalette({
    required this.period,
    required this.background,
    required this.surface,
    required this.surfaceElevated,
    required this.primary,
    required this.primarySoft,
    required this.accent,
    required this.textPrimary,
    required this.textSecondary,
    required this.border,
    required this.patternColor,
    required this.heroGradientStart,
    required this.heroGradientEnd,
  });

  final PrayerPeriod period;
  final Color background;
  final Color surface;
  final Color surfaceElevated;
  final Color primary;
  final Color primarySoft;
  final Color accent;
  final Color textPrimary;
  final Color textSecondary;
  final Color border;
  final Color patternColor;
  final Color heroGradientStart;
  final Color heroGradientEnd;

  static const fajr = SakeenahPalette(
    period: PrayerPeriod.fajr,
    background: Color(0xFFF3F6FB),
    surface: Color(0xFFFFFFFF),
    surfaceElevated: Color(0xFFEAF0F9),
    primary: Color(0xFF3E5C8A),
    primarySoft: Color(0xFFE2E9F5),
    accent: Color(0xFFD99AA5),
    textPrimary: Color(0xFF1A2433),
    textSecondary: Color(0xFF5D6C80),
    border: Color(0xFFDCE4EF),
    patternColor: Color(0x143E5C8A),
    heroGradientStart: Color(0xFF2F4A73),
    heroGradientEnd: Color(0xFF5A6FA0),
  );

  static const duhaDhuhr = SakeenahPalette(
    period: PrayerPeriod.duhaDhuhr,
    background: Color(0xFFF8F6F1),
    surface: Color(0xFFFFFFFF),
    surfaceElevated: Color(0xFFF0EDE5),
    primary: Color(0xFF1F6E5C),
    primarySoft: Color(0xFFE2F0EB),
    accent: Color(0xFFC7A459),
    textPrimary: Color(0xFF1B2723),
    textSecondary: Color(0xFF5E6B66),
    border: Color(0xFFE3DED2),
    patternColor: Color(0x141F6E5C),
    heroGradientStart: Color(0xFF185A4B),
    heroGradientEnd: Color(0xFF2C826E),
  );

  static const asr = SakeenahPalette(
    period: PrayerPeriod.asr,
    background: Color(0xFFF8F3EC),
    surface: Color(0xFFFFFDF9),
    surfaceElevated: Color(0xFFF1E8DC),
    primary: Color(0xFF8C6239),
    primarySoft: Color(0xFFF3E7D8),
    accent: Color(0xFFC59B6D),
    textPrimary: Color(0xFF2A2118),
    textSecondary: Color(0xFF6E5E4F),
    border: Color(0xFFE6D9C8),
    patternColor: Color(0x148C6239),
    heroGradientStart: Color(0xFF754F2C),
    heroGradientEnd: Color(0xFFA6784B),
  );

  static const maghrib = SakeenahPalette(
    period: PrayerPeriod.maghrib,
    background: Color(0xFFFAF2EC),
    surface: Color(0xFFFFFCFA),
    surfaceElevated: Color(0xFFF4E4D8),
    primary: Color(0xFFA4532E),
    primarySoft: Color(0xFFF7E4DA),
    accent: Color(0xFFD88A4B),
    textPrimary: Color(0xFF2D1E17),
    textSecondary: Color(0xFF755A4C),
    border: Color(0xFFEBD4C5),
    patternColor: Color(0x14A4532E),
    heroGradientStart: Color(0xFF6E3326),
    heroGradientEnd: Color(0xFFC26E3F),
  );

  static const ishaNight = SakeenahPalette(
    period: PrayerPeriod.ishaNight,
    background: Color(0xFF000000),
    surface: Color(0xFF0E1216),
    surfaceElevated: Color(0xFF171D23),
    primary: Color(0xFF6BB39B),
    primarySoft: Color(0xFF162722),
    accent: Color(0xFFD2B26F),
    textPrimary: Color(0xFFEDF1F0),
    textSecondary: Color(0xFF96A4A0),
    border: Color(0xFF1F272E),
    patternColor: Color(0x146BB39B),
    heroGradientStart: Color(0xFF0C181C),
    heroGradientEnd: Color(0xFF17322D),
  );

  static SakeenahPalette forPeriod(PrayerPeriod period) => switch (period) {
        PrayerPeriod.fajr => fajr,
        PrayerPeriod.duhaDhuhr => duhaDhuhr,
        PrayerPeriod.asr => asr,
        PrayerPeriod.maghrib => maghrib,
        PrayerPeriod.ishaNight => ishaNight,
      };

  @override
  SakeenahPalette copyWith({
    PrayerPeriod? period,
    Color? background,
    Color? surface,
    Color? surfaceElevated,
    Color? primary,
    Color? primarySoft,
    Color? accent,
    Color? textPrimary,
    Color? textSecondary,
    Color? border,
    Color? patternColor,
    Color? heroGradientStart,
    Color? heroGradientEnd,
  }) {
    return SakeenahPalette(
      period: period ?? this.period,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      primary: primary ?? this.primary,
      primarySoft: primarySoft ?? this.primarySoft,
      accent: accent ?? this.accent,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      border: border ?? this.border,
      patternColor: patternColor ?? this.patternColor,
      heroGradientStart: heroGradientStart ?? this.heroGradientStart,
      heroGradientEnd: heroGradientEnd ?? this.heroGradientEnd,
    );
  }

  @override
  SakeenahPalette lerp(ThemeExtension<SakeenahPalette>? other, double t) {
    if (other is! SakeenahPalette) return this;
    return SakeenahPalette(
      period: t < 0.5 ? period : other.period,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      border: Color.lerp(border, other.border, t)!,
      patternColor: Color.lerp(patternColor, other.patternColor, t)!,
      heroGradientStart: Color.lerp(heroGradientStart, other.heroGradientStart, t)!,
      heroGradientEnd: Color.lerp(heroGradientEnd, other.heroGradientEnd, t)!,
    );
  }
}

extension SakeenahThemeContext on BuildContext {
  SakeenahPalette get sakeenah =>
      Theme.of(this).extension<SakeenahPalette>() ?? SakeenahPalette.duhaDhuhr;
}
