import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_language.dart';

class ClearzoneColors {
  ClearzoneColors._();

  // Primary brand colors extracted from the Clearzone brand deck
  static const Color deepForest = Color(0xFF013C30);
  static const Color forestDarker = Color(0xFF002B22);
  static const Color forestSurface = Color(0xFF04493B);
  static const Color forestElevated = Color(0xFF075746);
  static const Color forestBorder = Color(0xFF146352);

  static const Color emerald = Color(0xFF2DCE65);
  static const Color emeraldSoft = Color(0xFF3FD875);
  static const Color mint = Color(0xFFA8F0BE);
  static const Color mintMuted = Color(0xFF83D9A0);

  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textBody = Color(0xFFCDE2D9);
  static const Color textMuted = Color(0xFF8DB3A5);
  static const Color textOnMint = Color(0xFF013C30);
  static const Color textOnMintMuted = Color(0xFF134F41);

  static const Color warningAmber = Color(0xFFF3C669);
  static const Color infoTeal = Color(0xFF6EDEC1);
}

class ClearzoneTheme {
  ClearzoneTheme._();

  static const double desktopBreakpoint = 860.0;
  static const double maxContentWidth = 1140.0;

  static ThemeData darkTheme({AppLanguage language = AppLanguage.en}) {
    final isArabic = language == AppLanguage.ar;

    TextStyle heading({
      required double fontSize,
      FontWeight fontWeight = FontWeight.w500,
      double letterSpacing = 0,
      double height = 1.25,
      Color color = ClearzoneColors.textWhite,
    }) =>
        isArabic
            ? GoogleFonts.cairo(
                fontSize: fontSize,
                fontWeight: fontWeight == FontWeight.w400
                    ? FontWeight.w600
                    : fontWeight,
                letterSpacing: 0,
                height: height + 0.08,
                color: color,
              )
            : GoogleFonts.montserrat(
                fontSize: fontSize,
                fontWeight: fontWeight,
                letterSpacing: letterSpacing,
                height: height,
                color: color,
              );

    TextStyle body({
      required double fontSize,
      FontWeight fontWeight = FontWeight.w400,
      double height = 1.55,
      Color color = ClearzoneColors.textBody,
    }) =>
        isArabic
            ? GoogleFonts.cairo(
                fontSize: fontSize,
                fontWeight: fontWeight,
                height: height,
                color: color,
              )
            : GoogleFonts.inter(
                fontSize: fontSize,
                fontWeight: fontWeight,
                height: height,
                color: color,
              );

    final colorScheme = const ColorScheme.dark(
      primary: ClearzoneColors.emerald,
      onPrimary: ClearzoneColors.deepForest,
      secondary: ClearzoneColors.mint,
      onSecondary: ClearzoneColors.deepForest,
      surface: ClearzoneColors.forestSurface,
      onSurface: ClearzoneColors.textWhite,
      error: Color(0xFFFF8A80),
      onError: ClearzoneColors.forestDarker,
    );

    final textTheme = TextTheme(
      displayLarge: heading(
        fontSize: 44,
        fontWeight: FontWeight.w400,
        letterSpacing: 3.5,
        height: 1.15,
      ),
      displayMedium: heading(
        fontSize: 32,
        fontWeight: FontWeight.w400,
        letterSpacing: 2.6,
        height: 1.2,
      ),
      headlineMedium: heading(
        fontSize: 22,
        fontWeight: FontWeight.w500,
        letterSpacing: 1.8,
        height: 1.25,
      ),
      titleLarge: heading(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.6,
      ),
      titleMedium: heading(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.4,
      ),
      bodyLarge: body(fontSize: 15.5, height: 1.6),
      bodyMedium: body(fontSize: 14, height: 1.55),
      labelLarge: heading(
        fontSize: 13.5,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.7,
      ),
      labelMedium: heading(
        fontSize: 11.5,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.1,
        color: ClearzoneColors.mint,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: ClearzoneColors.deepForest,
      canvasColor: ClearzoneColors.deepForest,
      dividerColor: ClearzoneColors.forestBorder,
      textTheme: textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: ClearzoneColors.deepForest,
        foregroundColor: ClearzoneColors.textWhite,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: ClearzoneColors.forestSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: ClearzoneColors.forestBorder, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ClearzoneColors.forestDarker.withValues(alpha: 0.55),
        hintStyle: GoogleFonts.inter(
          color: ClearzoneColors.textMuted,
          fontSize: 14,
        ),
        labelStyle: GoogleFonts.montserrat(
          color: ClearzoneColors.mint,
          fontSize: 12.5,
          letterSpacing: 0.5,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: ClearzoneColors.forestBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: ClearzoneColors.forestBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: ClearzoneColors.emerald,
            width: 1.6,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFFF8A80)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: ClearzoneColors.forestElevated,
        contentTextStyle: GoogleFonts.inter(
          color: ClearzoneColors.textWhite,
          fontSize: 14,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: ClearzoneColors.emerald),
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
