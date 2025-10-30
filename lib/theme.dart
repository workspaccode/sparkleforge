import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GameColors {
  static const purple = Color(0xFF7C4DFF);
  static const purpleDark = Color(0xFF5E35B1);
  static const pink = Color(0xFFFF4081);
  static const cyan = Color(0xFF00E5FF);
  static const yellow = Color(0xFFFFD600);
  static const green = Color(0xFF76FF03);
  static const orange = Color(0xFFFF6E40);
  static const white = Color(0xFFFFFFFF);
  static const background = Color(0xFF6C63FF);
  static const cardBg = Color(0xFFFFFFFF);
  static const textDark = Color(0xFF2D3436);
  static const textLight = Color(0xFFFFFFFF);
}

class LightModeColors {
  static const lightPrimary = GameColors.purple;
  static const lightOnPrimary = GameColors.white;
  static const lightPrimaryContainer = GameColors.purple;
  static const lightOnPrimaryContainer = GameColors.white;
  static const lightSecondary = GameColors.pink;
  static const lightOnSecondary = GameColors.white;
  static const lightTertiary = GameColors.cyan;
  static const lightOnTertiary = GameColors.white;
  static const lightError = Color(0xFFFF5252);
  static const lightOnError = GameColors.white;
  static const lightErrorContainer = Color(0xFFFFDAD6);
  static const lightOnErrorContainer = Color(0xFF410002);
  static const lightInversePrimary = GameColors.purpleDark;
  static const lightShadow = Color(0xFF000000);
  static const lightSurface = GameColors.background;
  static const lightOnSurface = GameColors.white;
  static const lightAppBarBackground = GameColors.background;
}

class DarkModeColors {
  static const darkPrimary = GameColors.purple;
  static const darkOnPrimary = GameColors.white;
  static const darkPrimaryContainer = GameColors.purpleDark;
  static const darkOnPrimaryContainer = GameColors.white;
  static const darkSecondary = GameColors.pink;
  static const darkOnSecondary = GameColors.white;
  static const darkTertiary = GameColors.cyan;
  static const darkOnTertiary = GameColors.white;
  static const darkError = Color(0xFFFF5252);
  static const darkOnError = GameColors.white;
  static const darkErrorContainer = Color(0xFF93000A);
  static const darkOnErrorContainer = Color(0xFFFFDAD6);
  static const darkInversePrimary = GameColors.purple;
  static const darkShadow = Color(0xFF000000);
  static const darkSurface = GameColors.background;
  static const darkOnSurface = GameColors.white;
  static const darkAppBarBackground = GameColors.background;
}

class FontSizes {
  static const double displayLarge = 57.0;
  static const double displayMedium = 45.0;
  static const double displaySmall = 36.0;
  static const double headlineLarge = 32.0;
  static const double headlineMedium = 24.0;
  static const double headlineSmall = 22.0;
  static const double titleLarge = 22.0;
  static const double titleMedium = 18.0;
  static const double titleSmall = 16.0;
  static const double labelLarge = 16.0;
  static const double labelMedium = 14.0;
  static const double labelSmall = 12.0;
  static const double bodyLarge = 16.0;
  static const double bodyMedium = 14.0;
  static const double bodySmall = 12.0;
}

ThemeData get lightTheme => ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.light(
    primary: LightModeColors.lightPrimary,
    onPrimary: LightModeColors.lightOnPrimary,
    primaryContainer: LightModeColors.lightPrimaryContainer,
    onPrimaryContainer: LightModeColors.lightOnPrimaryContainer,
    secondary: LightModeColors.lightSecondary,
    onSecondary: LightModeColors.lightOnSecondary,
    tertiary: LightModeColors.lightTertiary,
    onTertiary: LightModeColors.lightOnTertiary,
    error: LightModeColors.lightError,
    onError: LightModeColors.lightOnError,
    errorContainer: LightModeColors.lightErrorContainer,
    onErrorContainer: LightModeColors.lightOnErrorContainer,
    inversePrimary: LightModeColors.lightInversePrimary,
    shadow: LightModeColors.lightShadow,
    surface: LightModeColors.lightSurface,
    onSurface: LightModeColors.lightOnSurface,
  ),
  brightness: Brightness.light,
  scaffoldBackgroundColor: GameColors.background,
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent,
    foregroundColor: GameColors.white,
    elevation: 0,
  ),
  textTheme: TextTheme(
    displayLarge: GoogleFonts.fredoka(fontSize: FontSizes.displayLarge, fontWeight: FontWeight.bold, color: GameColors.white),
    displayMedium: GoogleFonts.fredoka(fontSize: FontSizes.displayMedium, fontWeight: FontWeight.bold, color: GameColors.white),
    displaySmall: GoogleFonts.fredoka(fontSize: FontSizes.displaySmall, fontWeight: FontWeight.bold, color: GameColors.white),
    headlineLarge: GoogleFonts.fredoka(fontSize: FontSizes.headlineLarge, fontWeight: FontWeight.bold, color: GameColors.white),
    headlineMedium: GoogleFonts.fredoka(fontSize: FontSizes.headlineMedium, fontWeight: FontWeight.w600, color: GameColors.white),
    headlineSmall: GoogleFonts.fredoka(fontSize: FontSizes.headlineSmall, fontWeight: FontWeight.w600, color: GameColors.white),
    titleLarge: GoogleFonts.fredoka(fontSize: FontSizes.titleLarge, fontWeight: FontWeight.w600, color: GameColors.white),
    titleMedium: GoogleFonts.fredoka(fontSize: FontSizes.titleMedium, fontWeight: FontWeight.w500, color: GameColors.white),
    titleSmall: GoogleFonts.fredoka(fontSize: FontSizes.titleSmall, fontWeight: FontWeight.w500, color: GameColors.white),
    labelLarge: GoogleFonts.fredoka(fontSize: FontSizes.labelLarge, fontWeight: FontWeight.w600, color: GameColors.white),
    labelMedium: GoogleFonts.fredoka(fontSize: FontSizes.labelMedium, fontWeight: FontWeight.w500, color: GameColors.white),
    labelSmall: GoogleFonts.fredoka(fontSize: FontSizes.labelSmall, fontWeight: FontWeight.w500, color: GameColors.white),
    bodyLarge: GoogleFonts.fredoka(fontSize: FontSizes.bodyLarge, fontWeight: FontWeight.normal, color: GameColors.white),
    bodyMedium: GoogleFonts.fredoka(fontSize: FontSizes.bodyMedium, fontWeight: FontWeight.normal, color: GameColors.white),
    bodySmall: GoogleFonts.fredoka(fontSize: FontSizes.bodySmall, fontWeight: FontWeight.normal, color: GameColors.white),
  ),
);

ThemeData get darkTheme => ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.dark(
    primary: DarkModeColors.darkPrimary,
    onPrimary: DarkModeColors.darkOnPrimary,
    primaryContainer: DarkModeColors.darkPrimaryContainer,
    onPrimaryContainer: DarkModeColors.darkOnPrimaryContainer,
    secondary: DarkModeColors.darkSecondary,
    onSecondary: DarkModeColors.darkOnSecondary,
    tertiary: DarkModeColors.darkTertiary,
    onTertiary: DarkModeColors.darkOnTertiary,
    error: DarkModeColors.darkError,
    onError: DarkModeColors.darkOnError,
    errorContainer: DarkModeColors.darkErrorContainer,
    onErrorContainer: DarkModeColors.darkOnErrorContainer,
    inversePrimary: DarkModeColors.darkInversePrimary,
    shadow: DarkModeColors.darkShadow,
    surface: DarkModeColors.darkSurface,
    onSurface: DarkModeColors.darkOnSurface,
  ),
  brightness: Brightness.dark,
  scaffoldBackgroundColor: GameColors.background,
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent,
    foregroundColor: GameColors.white,
    elevation: 0,
  ),
  textTheme: TextTheme(
    displayLarge: GoogleFonts.fredoka(fontSize: FontSizes.displayLarge, fontWeight: FontWeight.bold, color: GameColors.white),
    displayMedium: GoogleFonts.fredoka(fontSize: FontSizes.displayMedium, fontWeight: FontWeight.bold, color: GameColors.white),
    displaySmall: GoogleFonts.fredoka(fontSize: FontSizes.displaySmall, fontWeight: FontWeight.bold, color: GameColors.white),
    headlineLarge: GoogleFonts.fredoka(fontSize: FontSizes.headlineLarge, fontWeight: FontWeight.bold, color: GameColors.white),
    headlineMedium: GoogleFonts.fredoka(fontSize: FontSizes.headlineMedium, fontWeight: FontWeight.w600, color: GameColors.white),
    headlineSmall: GoogleFonts.fredoka(fontSize: FontSizes.headlineSmall, fontWeight: FontWeight.w600, color: GameColors.white),
    titleLarge: GoogleFonts.fredoka(fontSize: FontSizes.titleLarge, fontWeight: FontWeight.w600, color: GameColors.white),
    titleMedium: GoogleFonts.fredoka(fontSize: FontSizes.titleMedium, fontWeight: FontWeight.w500, color: GameColors.white),
    titleSmall: GoogleFonts.fredoka(fontSize: FontSizes.titleSmall, fontWeight: FontWeight.w500, color: GameColors.white),
    labelLarge: GoogleFonts.fredoka(fontSize: FontSizes.labelLarge, fontWeight: FontWeight.w600, color: GameColors.white),
    labelMedium: GoogleFonts.fredoka(fontSize: FontSizes.labelMedium, fontWeight: FontWeight.w500, color: GameColors.white),
    labelSmall: GoogleFonts.fredoka(fontSize: FontSizes.labelSmall, fontWeight: FontWeight.w500, color: GameColors.white),
    bodyLarge: GoogleFonts.fredoka(fontSize: FontSizes.bodyLarge, fontWeight: FontWeight.normal, color: GameColors.white),
    bodyMedium: GoogleFonts.fredoka(fontSize: FontSizes.bodyMedium, fontWeight: FontWeight.normal, color: GameColors.white),
    bodySmall: GoogleFonts.fredoka(fontSize: FontSizes.bodySmall, fontWeight: FontWeight.normal, color: GameColors.white),
  ),
);
