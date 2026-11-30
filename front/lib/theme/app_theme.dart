import 'package:material_ui/material_ui.dart';

/// Thème centralisé de l'application.
class AppTheme {
  static const Color seed = Color(0xFF1F5FBF);

  static ThemeData light() {
    final cs = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.light,
    );
    return _build(cs).copyWith(scaffoldBackgroundColor: const Color(0xFFF5F7FB));
  }

  static ThemeData dark() {
    final cs = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.dark,
    );
    return _build(cs);
  }

  static ThemeData _build(ColorScheme cs) {
    final base = ThemeData(useMaterial3: true, colorScheme: cs);
    final radius = BorderRadius.circular(14);

    OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: c, width: w),
        );

    return base.copyWith(
        textTheme: base.textTheme.copyWith(
        headlineSmall: base.textTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.w800,
          letterSpacing: -0.4,
        ),
        titleLarge: base.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
        ),
        titleMedium: base.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: cs.onSurface,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.3,
          color: cs.onSurface,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: cs.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: cs.outlineVariant.withValues(alpha: 0.6)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cs.surface,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: border(cs.outlineVariant),
        enabledBorder: border(cs.outlineVariant),
        focusedBorder: border(cs.primary, 1.8),
        errorBorder: border(cs.error),
        focusedErrorBorder: border(cs.error, 1.8),
      ),
      chipTheme: base.chipTheme.copyWith(
        shape: const StadiumBorder(),
        side: BorderSide(color: cs.outlineVariant),
        backgroundColor: cs.surface,
        selectedColor: cs.primaryContainer,
        labelStyle: TextStyle(
          fontWeight: FontWeight.w600,
          color: cs.onSurface,
        ),
        showCheckmark: false,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(borderRadius: radius),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
    );
  }
}

/// Icône associée à chaque type de logement.
IconData iconeType(String type) {
  switch (type.toLowerCase()) {
    case 'chambre':
      return Icons.bed_outlined;
    case 'studio':
      return Icons.weekend_outlined;
    case 'colocation':
      return Icons.groups_outlined;
    case 'appartement':
      return Icons.apartment_outlined;
    default:
      return Icons.home_outlined;
  }
}

/// Couleur d'accent associée à chaque type de logement.
Color couleurType(String type) {
  switch (type.toLowerCase()) {
    case 'chambre':
      return const Color(0xFF2E7D6B);
    case 'studio':
      return const Color(0xFF7B5CC4);
    case 'colocation':
      return const Color(0xFFE08A1E);
    case 'appartement':
      return const Color(0xFF1F5FBF);
    default:
      return const Color(0xFF546E7A);
  }
}

String majuscule(String s) =>
    s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

String formatDate(DateTime d) {
  final j = d.day.toString().padLeft(2, '0');
  final m = d.month.toString().padLeft(2, '0');
  return '$j/$m/${d.year}';
}
