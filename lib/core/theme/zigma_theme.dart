import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Design tokens and Material 3 theme for the Zigma Employee Management System.
abstract final class ZigmaTheme {
  static const Color primaryObsidian = Color(0xFF0B1120);
  static const Color primaryNavy = Color(0xFF0F172A);
  static const Color primaryIndigoDeep = Color(0xFF1E1B4B);
  static const Color accentIndigo = Color(0xFF4F46E5);
  static const Color accentViolet = Color(0xFF7C3AED);
  static const Color accentIndigoSoft = Color(0xFFEEF2FF);
  static const Color surfaceBackground = Color(0xFFF4F6FB);
  static const Color surfaceElevated = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF8FAFC);
  static const Color borderSubtle = Color(0xFFE2E8F0);
  static const Color borderStrong = Color(0xFFCBD5E1);
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF475569);
  static const Color textMuted = Color(0xFF64748B);
  static const Color successEmerald = Color(0xFF059669);
  static const Color successEmeraldSoft = Color(0xFFECFDF5);
  static const Color infoSky = Color(0xFF0284C7);
  static const Color infoSkySoft = Color(0xFFF0F9FF);
  static const Color warningAmber = Color(0xFFD97706);
  static const Color warningAmberSoft = Color(0xFFFFFBEB);
  static const Color errorRose = Color(0xFFE11D48);

  static const double maxContentWidth = 1280.0;
  static const double mobileBreakpoint = 600.0;
  static const double desktopBreakpoint = 1024.0;

  static const List<List<Color>> avatarGradients = [
    [Color(0xFF4F46E5), Color(0xFF7C3AED)],
    [Color(0xFF0284C7), Color(0xFF2563EB)],
    [Color(0xFF059669), Color(0xFF0D9488)],
    [Color(0xFFD97706), Color(0xFFEA580C)],
    [Color(0xFFDB2777), Color(0xFF9333EA)],
    [Color(0xFF0F766E), Color(0xFF0284C7)],
  ];

  static List<Color> avatarGradientFor(int employeeId) {
    return avatarGradients[employeeId.abs() % avatarGradients.length];
  }

  static List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: primaryObsidian.withValues(alpha: 0.04),
          blurRadius: 18,
          offset: const Offset(0, 6),
        ),
        BoxShadow(
          color: primaryObsidian.withValues(alpha: 0.02),
          blurRadius: 4,
          offset: const Offset(0, 1),
        ),
      ];

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: accentIndigo,
      brightness: Brightness.light,
      surface: surfaceBackground,
    );

    final baseTheme = ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: surfaceBackground,
    );

    return baseTheme.copyWith(
      textTheme: GoogleFonts.poppinsTextTheme(baseTheme.textTheme),
      primaryTextTheme: GoogleFonts.poppinsTextTheme(baseTheme.primaryTextTheme),
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryObsidian,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: surfaceElevated,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: borderSubtle),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceMuted,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: accentIndigo, width: 1.6),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: accentIndigoSoft,
        labelStyle: const TextStyle(
          color: accentIndigo,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        side: BorderSide.none,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
