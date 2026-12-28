import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Custom realistic visual tokens tailored to Manayra (منايره).
///
/// Dark theme ("ليالي النيل / Nile Night"): deep obsidian-basalt surfaces,
/// warm burnished lantern gold, moonlit Nile slate-teal, and subtle Nubian clay.
///
/// Light theme ("رمال أسوان / Aswan Sandstone"): natural warm limestone paper,
/// crisp porcelain cards, deep aged brass, river teal, and terracotta accents.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.heroGradient,
    required this.heroBorder,
    required this.bioGradient,
    required this.bioBorder,
    required this.brandGradient,
    required this.brandShadow,
    required this.mediaScrim,
    required this.mediaPlayBg,
    required this.mediaPlayBorder,
    required this.mediaBadgeBg,
    required this.cardShadow,
    required this.miniPlayerShadow,
    required this.surfaceOverlay,
    required this.favoriteActive,
    required this.activeGlow,
  });

  final List<Color> heroGradient;
  final Color heroBorder;
  final List<Color> bioGradient;
  final Color bioBorder;
  final List<Color> brandGradient;
  final Color brandShadow;
  final List<Color> mediaScrim;
  final Color mediaPlayBg;
  final Color mediaPlayBorder;
  final Color mediaBadgeBg;
  final List<BoxShadow> cardShadow;
  final List<BoxShadow> miniPlayerShadow;
  final Color surfaceOverlay;
  final Color favoriteActive;
  final Color activeGlow;

  static const AppPalette dark = AppPalette(
    heroGradient: <Color>[
      Color(0xFF282014),
      Color(0xFF171D23),
      Color(0xFF122124),
    ],
    heroBorder: Color(0xFF3E3524),
    bioGradient: <Color>[
      Color(0xFF2B2017),
      Color(0xFF1B1C21),
      Color(0xFF142124),
    ],
    bioBorder: Color(0xFF423225),
    brandGradient: <Color>[
      Color(0xFFF0BC63),
      Color(0xFFC97A2E),
      Color(0xFF9F4E31),
    ],
    brandShadow: Color(0x55E6A94D),
    mediaScrim: <Color>[
      Color(0x000B0E12),
      Color(0x140B0E12),
      Color(0xB80B0E12),
    ],
    mediaPlayBg: Color(0xA6101418),
    mediaPlayBorder: Color(0xE6F1EEE8),
    mediaBadgeBg: Color(0xC2101418),
    cardShadow: <BoxShadow>[
      BoxShadow(
        color: Color(0x40000000),
        blurRadius: 14,
        offset: Offset(0, 6),
      ),
    ],
    miniPlayerShadow: <BoxShadow>[
      BoxShadow(
        color: Color(0x59000000),
        blurRadius: 16,
        offset: Offset(0, -4),
      ),
    ],
    surfaceOverlay: Color(0xB81D232A),
    favoriteActive: Color(0xFFE66E73),
    activeGlow: Color(0x33E6A94D),
  );

  static const AppPalette light = AppPalette(
    heroGradient: <Color>[
      Color(0xFFF7E9CF),
      Color(0xFFEEE8DC),
      Color(0xFFDCE9EA),
    ],
    heroBorder: Color(0xFFDFD2B8),
    bioGradient: <Color>[
      Color(0xFFF6E6CF),
      Color(0xFFF0E6DD),
      Color(0xFFE1ECEB),
    ],
    bioBorder: Color(0xFFDECBB5),
    brandGradient: <Color>[
      Color(0xFFDC9130),
      Color(0xFFB36319),
      Color(0xFF8F4026),
    ],
    brandShadow: Color(0x409F5E12),
    mediaScrim: <Color>[
      Color(0x00141210),
      Color(0x12141210),
      Color(0xA8141210),
    ],
    mediaPlayBg: Color(0x991C1A16),
    mediaPlayBorder: Color(0xF2FAF8F4),
    mediaBadgeBg: Color(0xBF1C1A16),
    cardShadow: <BoxShadow>[
      BoxShadow(
        color: Color(0x121B1A17),
        blurRadius: 14,
        offset: Offset(0, 5),
      ),
      BoxShadow(
        color: Color(0x081B1A17),
        blurRadius: 3,
        offset: Offset(0, 1),
      ),
    ],
    miniPlayerShadow: <BoxShadow>[
      BoxShadow(
        color: Color(0x161B1A17),
        blurRadius: 14,
        offset: Offset(0, -3),
      ),
    ],
    surfaceOverlay: Color(0xCCFCFBF8),
    favoriteActive: Color(0xFFB8393D),
    activeGlow: Color(0x269F5E12),
  );

  @override
  AppPalette copyWith({
    List<Color>? heroGradient,
    Color? heroBorder,
    List<Color>? bioGradient,
    Color? bioBorder,
    List<Color>? brandGradient,
    Color? brandShadow,
    List<Color>? mediaScrim,
    Color? mediaPlayBg,
    Color? mediaPlayBorder,
    Color? mediaBadgeBg,
    List<BoxShadow>? cardShadow,
    List<BoxShadow>? miniPlayerShadow,
    Color? surfaceOverlay,
    Color? favoriteActive,
    Color? activeGlow,
  }) {
    return AppPalette(
      heroGradient: heroGradient ?? this.heroGradient,
      heroBorder: heroBorder ?? this.heroBorder,
      bioGradient: bioGradient ?? this.bioGradient,
      bioBorder: bioBorder ?? this.bioBorder,
      brandGradient: brandGradient ?? this.brandGradient,
      brandShadow: brandShadow ?? this.brandShadow,
      mediaScrim: mediaScrim ?? this.mediaScrim,
      mediaPlayBg: mediaPlayBg ?? this.mediaPlayBg,
      mediaPlayBorder: mediaPlayBorder ?? this.mediaPlayBorder,
      mediaBadgeBg: mediaBadgeBg ?? this.mediaBadgeBg,
      cardShadow: cardShadow ?? this.cardShadow,
      miniPlayerShadow: miniPlayerShadow ?? this.miniPlayerShadow,
      surfaceOverlay: surfaceOverlay ?? this.surfaceOverlay,
      favoriteActive: favoriteActive ?? this.favoriteActive,
      activeGlow: activeGlow ?? this.activeGlow,
    );
  }

  @override
  AppPalette lerp(covariant ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      heroGradient: _lerpColorList(heroGradient, other.heroGradient, t),
      heroBorder: Color.lerp(heroBorder, other.heroBorder, t)!,
      bioGradient: _lerpColorList(bioGradient, other.bioGradient, t),
      bioBorder: Color.lerp(bioBorder, other.bioBorder, t)!,
      brandGradient: _lerpColorList(brandGradient, other.brandGradient, t),
      brandShadow: Color.lerp(brandShadow, other.brandShadow, t)!,
      mediaScrim: _lerpColorList(mediaScrim, other.mediaScrim, t),
      mediaPlayBg: Color.lerp(mediaPlayBg, other.mediaPlayBg, t)!,
      mediaPlayBorder: Color.lerp(mediaPlayBorder, other.mediaPlayBorder, t)!,
      mediaBadgeBg: Color.lerp(mediaBadgeBg, other.mediaBadgeBg, t)!,
      cardShadow: t < 0.5 ? cardShadow : other.cardShadow,
      miniPlayerShadow: t < 0.5 ? miniPlayerShadow : other.miniPlayerShadow,
      surfaceOverlay: Color.lerp(surfaceOverlay, other.surfaceOverlay, t)!,
      favoriteActive: Color.lerp(favoriteActive, other.favoriteActive, t)!,
      activeGlow: Color.lerp(activeGlow, other.activeGlow, t)!,
    );
  }

  static List<Color> _lerpColorList(List<Color> a, List<Color> b, double t) {
    final int len = a.length < b.length ? a.length : b.length;
    return List<Color>.generate(
      len,
      (int i) => Color.lerp(a[i], b[i], t)!,
    );
  }
}

extension AppPaletteContext on BuildContext {
  AppPalette get palette =>
      Theme.of(this).extension<AppPalette>() ??
      (Theme.of(this).brightness == Brightness.dark
          ? AppPalette.dark
          : AppPalette.light);
}

class AppTheme {
  const AppTheme._();

  static const ColorScheme _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFE6A94D), // Burnished lantern gold
    onPrimary: Color(0xFF1E1304),
    primaryContainer: Color(0xFF3A2A13),
    onPrimaryContainer: Color(0xFFF6DFB8),
    secondary: Color(0xFF7FAEB3), // Moonlit Nile slate-teal
    onSecondary: Color(0xFF0D2022),
    secondaryContainer: Color(0xFF1B2E31),
    onSecondaryContainer: Color(0xFFCBE2E4),
    tertiary: Color(0xFFD28568), // Warm Nubian terracotta
    onTertiary: Color(0xFF2A120A),
    tertiaryContainer: Color(0xFF3A2118),
    onTertiaryContainer: Color(0xFFF3D3C7),
    error: Color(0xFFE66E73),
    onError: Color(0xFF2B0A0B),
    errorContainer: Color(0xFF4A1C1E),
    onErrorContainer: Color(0xFFF9D2D3),
    surface: Color(0xFF0E1115), // Obsidian Nile basalt
    onSurface: Color(0xFFF1EEE8), // Soft warm ivory
    onSurfaceVariant: Color(0xFFA3A7AE), // Balanced slate gray
    surfaceContainerLowest: Color(0xFF0A0C10),
    surfaceContainerLow: Color(0xFF15191F), // Card surface
    surfaceContainer: Color(0xFF1B2027), // Nav & sheets
    surfaceContainerHigh: Color(0xFF222831), // Mini-player & elevated UI
    surfaceContainerHighest: Color(0xFF2C333E),
    outline: Color(0xFF48515E),
    outlineVariant: Color(0xFF2A313B), // Crisp hairline
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    inverseSurface: Color(0xFFF1EEE8),
    onInverseSurface: Color(0xFF1A1D22),
    inversePrimary: Color(0xFF9F5E12),
  );

  static const ColorScheme _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF9F5E12), // Deep aged brass
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFF2E1C6),
    onPrimaryContainer: Color(0xFF3A2004),
    secondary: Color(0xFF265E66), // Deep Nile teal
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFD6E7E8),
    onSecondaryContainer: Color(0xFF0F2D31),
    tertiary: Color(0xFF96472E), // Aswan clay terracotta
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFF1DAD1),
    onTertiaryContainer: Color(0xFF381409),
    error: Color(0xFFB8393D),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFF9DEDC),
    onErrorContainer: Color(0xFF410E0B),
    surface: Color(0xFFF4F1EA), // Warm limestone linen
    onSurface: Color(0xFF1B1A17), // Deep warm ink
    onSurfaceVariant: Color(0xFF5E5950), // Grounded stone gray
    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFFCFBF8), // Crisp soft porcelain card
    surfaceContainer: Color(0xFFECE8DF), // Nav & sheets
    surfaceContainerHigh: Color(0xFFE4DFD4), // Mini-player & elevated UI
    surfaceContainerHighest: Color(0xFFDAD4C8),
    outline: Color(0xFF8B8478),
    outlineVariant: Color(0xFFDDD7CA), // Paper hairline
    shadow: Color(0xFF1B1A17),
    scrim: Color(0xFF141210),
    inverseSurface: Color(0xFF232528),
    onInverseSurface: Color(0xFFF4F1EA),
    inversePrimary: Color(0xFFE6A94D),
  );

  static ThemeData get dark => _build(_darkScheme, AppPalette.dark);
  static ThemeData get light => _build(_lightScheme, AppPalette.light);

  static ThemeData _build(ColorScheme scheme, AppPalette palette) {
    final bool isDark = scheme.brightness == Brightness.dark;

    return ThemeData(
      useMaterial3: true,
      brightness: scheme.brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      canvasColor: scheme.surface,
      extensions: <ThemeExtension<dynamic>>[palette],
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        shape: Border(
          bottom: BorderSide(
            color: scheme.outlineVariant.withValues(alpha: isDark ? 0.65 : 0.8),
            width: 0.8,
          ),
        ),
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
          statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
          systemNavigationBarColor: scheme.surfaceContainer,
          systemNavigationBarIconBrightness:
              isDark ? Brightness.light : Brightness.dark,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        indicatorColor: scheme.primary.withValues(alpha: isDark ? 0.2 : 0.16),
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        iconTheme: WidgetStateProperty.resolveWith<IconThemeData>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return IconThemeData(color: scheme.primary, size: 24);
            }
            return IconThemeData(color: scheme.onSurfaceVariant, size: 23);
          },
        ),
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return TextStyle(
                color: scheme.primary,
                fontWeight: FontWeight.w700,
                fontSize: 12,
              );
            }
            return TextStyle(
              color: scheme.onSurfaceVariant,
              fontWeight: FontWeight.w500,
              fontSize: 12,
            );
          },
        ),
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: scheme.outlineVariant.withValues(alpha: isDark ? 0.8 : 0.9),
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: scheme.surfaceContainerLow,
        selectedColor: scheme.primary.withValues(alpha: isDark ? 0.22 : 0.16),
        checkmarkColor: scheme.primary,
        side: BorderSide(
          color: scheme.outlineVariant.withValues(alpha: isDark ? 0.85 : 1),
        ),
        labelStyle: TextStyle(
          color: scheme.onSurface,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
        secondaryLabelStyle: TextStyle(
          color: scheme.primary,
          fontSize: 13,
          fontWeight: FontWeight.w700,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerLow,
        hintStyle: TextStyle(color: scheme.onSurfaceVariant),
        prefixIconColor: scheme.onSurfaceVariant,
        suffixIconColor: scheme.onSurfaceVariant,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: scheme.outlineVariant.withValues(alpha: isDark ? 0.8 : 1),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.primary, width: 1.4),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          disabledBackgroundColor: scheme.surfaceContainerHighest,
          disabledForegroundColor: scheme.onSurfaceVariant,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.primary,
          side: BorderSide(
            color: scheme.primary.withValues(alpha: isDark ? 0.55 : 0.45),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: scheme.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: scheme.onSurface,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        dragHandleColor: scheme.outline.withValues(alpha: 0.6),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 0.8,
        space: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: TextStyle(color: scheme.onInverseSurface),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      badgeTheme: BadgeThemeData(
        backgroundColor: scheme.primary,
        textColor: scheme.onPrimary,
      ),
      listTileTheme: ListTileThemeData(
        iconColor: scheme.onSurfaceVariant,
        textColor: scheme.onSurface,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
      ),
    );
  }
}
