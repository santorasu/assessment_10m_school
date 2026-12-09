import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Brand palette from the brief.
abstract final class AppColors {
  static const primary = Color(0xFF0891B2);
  static const primarySoft = Color(0xFFE6F6FA);
  static const ink = Color(0xFF0F2530);
  static const danger = Color(0xFFE5484D);
}

/// Spacing/radius tokens. Widgets read these from the theme instead of
/// sprinkling magic numbers; values scale with flutter_screenutil.
@immutable
class AppSpacing extends ThemeExtension<AppSpacing> {
  const AppSpacing({
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
    required this.pagePadding,
    required this.cardRadius,
  });

  factory AppSpacing.scaled() => AppSpacing(
    xs: 4.w,
    sm: 8.w,
    md: 12.w,
    lg: 16.w,
    xl: 24.w,
    pagePadding: 16.w,
    cardRadius: 18.r,
  );

  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double pagePadding;
  final double cardRadius;

  @override
  AppSpacing copyWith({
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? pagePadding,
    double? cardRadius,
  }) => AppSpacing(
    xs: xs ?? this.xs,
    sm: sm ?? this.sm,
    md: md ?? this.md,
    lg: lg ?? this.lg,
    xl: xl ?? this.xl,
    pagePadding: pagePadding ?? this.pagePadding,
    cardRadius: cardRadius ?? this.cardRadius,
  );

  @override
  AppSpacing lerp(AppSpacing? other, double t) {
    if (other == null) return this;
    double mix(double a, double b) => a + (b - a) * t;
    return AppSpacing(
      xs: mix(xs, other.xs),
      sm: mix(sm, other.sm),
      md: mix(md, other.md),
      lg: mix(lg, other.lg),
      xl: mix(xl, other.xl),
      pagePadding: mix(pagePadding, other.pagePadding),
      cardRadius: mix(cardRadius, other.cardRadius),
    );
  }
}

extension AppThemeX on ThemeData {
  AppSpacing get spacing => extension<AppSpacing>()!;
}

abstract final class AppTheme {
  static ThemeData light() => _base(Brightness.light);
  static ThemeData dark() => _base(Brightness.dark);

  static ThemeData _base(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: brightness,
        ).copyWith(
          primary: AppColors.primary,
          onPrimary: Colors.white,
          primaryContainer: isDark
              ? const Color(0xFF0B3B47)
              : AppColors.primarySoft,
          onPrimaryContainer: isDark ? const Color(0xFFBDEBF7) : AppColors.ink,
          surface: isDark ? const Color(0xFF0C1E27) : Colors.white,
          onSurface: isDark ? const Color(0xFFE6F6FA) : AppColors.ink,
          error: AppColors.danger,
          outlineVariant: isDark
              ? const Color(0xFF274653)
              : const Color(0xFFD7EAF0),
        );
    final spacing = AppSpacing.scaled();
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Roboto',
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: isDark
          ? const Color(0xFF08161D)
          : AppColors.primarySoft.withValues(alpha: 0.55),
      extensions: [spacing],
      textTheme: TextTheme(
        headlineSmall: TextStyle(
          fontSize: 24.sp,
          fontWeight: FontWeight.w800,
          color: scheme.onSurface,
        ),
        titleMedium: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w700,
          color: scheme.onSurface,
        ),
        bodyMedium: TextStyle(fontSize: 14.sp, height: 1.45),
        bodySmall: TextStyle(fontSize: 12.sp, height: 1.35),
        labelMedium: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w700),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: scheme.onSurface,
        titleTextStyle: TextStyle(
          fontFamily: 'Roboto',
          fontSize: 20.sp,
          fontWeight: FontWeight.w800,
          color: scheme.onSurface,
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999.r),
        ),
        side: BorderSide(color: scheme.outlineVariant),
        selectedColor: scheme.primary,
        labelStyle: TextStyle(
          fontFamily: 'Roboto',
          fontSize: 13.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14.r),
        ),
      ),
    );
  }
}
