import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ─────────────────────────────────────────────
//  SKY — Weather App Theme
//  Minimal, airy, light. Pale sky whites and
//  soft blues with warm sun and rain accents.
// ─────────────────────────────────────────────

class SkyColors {
  SkyColors._();

  // ── Core palette ──
  static const Color skyWhite = Color(
    0xFFF7FAFD,
  ); // near-white, faint blue tint
  static const Color cloudWhite = Color(0xFFFFFFFF);
  static const Color skyBlue = Color(0xFFD6EBF9); // soft daytime sky
  static const Color horizonBlue = Color(0xFF9DC8E8); // mid-sky horizon
  static const Color dayBlue = Color(0xFF4A9FD4); // clear day primary
  static const Color deepBlue = Color(0xFF1E6FA3); // deep sky / active

  // ── Weather condition accents ──
  static const Color sunYellow = Color(0xFFFFC94D); // sun / warm
  static const Color sunAmber = Color(0xFFFF9F2F); // sunset / high temp
  static const Color rainSlate = Color(0xFF7EA8C4); // overcast / rain
  static const Color stormGray = Color(0xFF90A4AE); // storm / cloudy
  static const Color snowIce = Color(0xFFE8F4FD); // snow / ice
  static const Color mistGray = Color(0xFFCFDDE6); // fog / mist

  // ── Text ──
  static const Color textPrimary = Color(0xFF1A2E3B); // deep navy-black
  static const Color textSecondary = Color(0xFF5A7A8E); // muted slate blue
  static const Color textHint = Color(0xFFA0B8C8); // faded blue-gray
  static const Color textOnDark = Color(0xFFF7FAFD); // on colored surfaces

  // ── Surfaces ──
  static const Color surfacePrimary = Color(0xFFFFFFFF);
  static const Color surfaceSecondary = Color(0xFFF0F7FC); // soft card bg
  static const Color surfaceTertiary = Color(0xFFE4F0F8); // inset / pill bg

  // ── Borders ──
  static const Color borderLight = Color(0xFFD8EAF4);
  static const Color borderMedium = Color(0xFFB8D4E8);

  // ── Status ──
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFE53935);

  // ── Gradients ──

  /// Clear day — hero / splash background
  static const LinearGradient clearDayGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF74BCEB), Color(0xFFB8DDEF), Color(0xFFE8F4FB)],
    stops: [0.0, 0.55, 1.0],
  );

  /// Warm afternoon — sunny day header
  static const LinearGradient sunsetGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFD06B), Color(0xFFFF9F2F)],
  );

  /// Overcast / rainy day
  static const LinearGradient overcastGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF90A4AE), Color(0xFFB0BEC5), Color(0xFFECF2F6)],
    stops: [0.0, 0.5, 1.0],
  );

  /// Snowy / cold day
  static const LinearGradient snowGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFB8D9EE), Color(0xFFDEEEF8), Color(0xFFF5F9FC)],
    stops: [0.0, 0.5, 1.0],
  );

  /// Card shimmer — subtle warm-white
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFFFFF), Color(0xFFF5F9FC)],
  );
}

// ─────────────────────────────────────────────
//  ThemeData
// ─────────────────────────────────────────────

class SkyTheme {
  SkyTheme._();

  static ThemeData get light {
    final colorScheme = ColorScheme(
      brightness: Brightness.light,

      primary: SkyColors.dayBlue,
      onPrimary: SkyColors.cloudWhite,
      primaryContainer: SkyColors.skyBlue,
      onPrimaryContainer: SkyColors.deepBlue,

      secondary: SkyColors.horizonBlue,
      onSecondary: SkyColors.cloudWhite,
      secondaryContainer: SkyColors.surfaceTertiary,
      onSecondaryContainer: SkyColors.deepBlue,

      tertiary: SkyColors.sunYellow,
      onTertiary: SkyColors.textPrimary,
      tertiaryContainer: Color(0xFFFFF3D6),
      onTertiaryContainer: Color(0xFF7A4500),

      error: SkyColors.error,
      onError: SkyColors.cloudWhite,
      errorContainer: Color(0xFFFFEBEE),
      onErrorContainer: Color(0xFFB71C1C),

      surface: SkyColors.surfacePrimary,
      onSurface: SkyColors.textPrimary,
      surfaceContainerHighest: SkyColors.surfaceTertiary,
      onSurfaceVariant: SkyColors.textSecondary,

      outline: SkyColors.borderMedium,
      outlineVariant: SkyColors.borderLight,
      shadow: Color(0x1A4A9FD4),
      scrim: Color(0x661A2E3B),
      inverseSurface: SkyColors.textPrimary,
      onInverseSurface: SkyColors.textOnDark,
      inversePrimary: SkyColors.horizonBlue,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,

      scaffoldBackgroundColor: SkyColors.skyWhite,

      // ── AppBar ──
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: SkyColors.textPrimary,
        elevation: 0,
        centerTitle: false,
        scrolledUnderElevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarBrightness: Brightness.light,
          statusBarIconBrightness: Brightness.dark,
          systemNavigationBarColor: SkyColors.skyWhite,
        ),
        titleTextStyle: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: SkyColors.textPrimary,
          letterSpacing: -0.2,
        ),
        iconTheme: IconThemeData(color: SkyColors.dayBlue),
      ),

      // ── ElevatedButton ──
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: SkyColors.dayBlue,
          foregroundColor: SkyColors.cloudWhite,
          disabledBackgroundColor: SkyColors.borderLight,
          disabledForegroundColor: SkyColors.textHint,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 15,
            letterSpacing: 0.1,
          ),
        ),
      ),

      // ── OutlinedButton ──
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: SkyColors.dayBlue,
          side: const BorderSide(color: SkyColors.borderMedium, width: 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          backgroundColor: SkyColors.surfacePrimary,
          textStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15),
        ),
      ),

      // ── TextButton ──
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: SkyColors.dayBlue,
          textStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15),
        ),
      ),

      // ── FAB ──
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: SkyColors.dayBlue,
        foregroundColor: SkyColors.cloudWhite,
        elevation: 4,
        highlightElevation: 8,
        shape: CircleBorder(),
      ),

      // ── TextField ──
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: SkyColors.surfaceSecondary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: SkyColors.borderLight, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: SkyColors.borderLight, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: SkyColors.dayBlue, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: SkyColors.error, width: 1),
        ),
        labelStyle: const TextStyle(
          color: SkyColors.textSecondary,
          fontSize: 14,
        ),
        hintStyle: const TextStyle(color: SkyColors.textHint, fontSize: 14),
        prefixIconColor: SkyColors.textHint,
        suffixIconColor: SkyColors.dayBlue,
        floatingLabelStyle: const TextStyle(
          color: SkyColors.dayBlue,
          fontSize: 13,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),

      // ── Card ──
      cardTheme: CardThemeData(
        color: SkyColors.surfacePrimary,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: SkyColors.borderLight, width: 1),
        ),
        margin: EdgeInsets.zero,
        shadowColor: const Color(0x1A4A9FD4),
      ),

      // ── BottomNavigationBar ──
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: SkyColors.surfacePrimary,
        selectedItemColor: SkyColors.dayBlue,
        unselectedItemColor: SkyColors.textHint,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 11,
        ),
        unselectedLabelStyle: TextStyle(fontSize: 11),
        showSelectedLabels: true,
        showUnselectedLabels: true,
      ),

      // ── NavigationBar (M3) ──
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: SkyColors.surfacePrimary,
        indicatorColor: SkyColors.skyBlue,
        elevation: 0,
        height: 64,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: SkyColors.deepBlue, size: 22);
          }
          return const IconThemeData(color: SkyColors.textHint, size: 22);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              color: SkyColors.deepBlue,
              fontWeight: FontWeight.w600,
              fontSize: 11,
            );
          }
          return const TextStyle(color: SkyColors.textHint, fontSize: 11);
        }),
      ),

      // ── Drawer ──
      drawerTheme: const DrawerThemeData(
        backgroundColor: SkyColors.surfacePrimary,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.horizontal(right: Radius.circular(24)),
        ),
      ),

      // ── ListTile ──
      listTileTheme: const ListTileThemeData(
        iconColor: SkyColors.dayBlue,
        textColor: SkyColors.textPrimary,
        tileColor: Colors.transparent,
        selectedTileColor: SkyColors.skyBlue,
        selectedColor: SkyColors.deepBlue,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      ),

      // ── Chip ──
      chipTheme: ChipThemeData(
        backgroundColor: SkyColors.surfaceTertiary,
        selectedColor: SkyColors.skyBlue,
        disabledColor: SkyColors.borderLight,
        labelStyle: const TextStyle(
          color: SkyColors.textSecondary,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        side: const BorderSide(color: SkyColors.borderLight, width: 1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      ),

      // ── Divider ──
      dividerTheme: const DividerThemeData(
        color: SkyColors.borderLight,
        thickness: 1,
        space: 1,
      ),

      // ── ProgressIndicator ──
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: SkyColors.dayBlue,
        linearTrackColor: SkyColors.skyBlue,
        circularTrackColor: SkyColors.skyBlue,
      ),

      // ── Switch ──
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? SkyColors.cloudWhite
              : SkyColors.borderMedium,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? SkyColors.dayBlue
              : SkyColors.surfaceTertiary,
        ),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),

      // ── Checkbox ──
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? SkyColors.dayBlue
              : Colors.transparent,
        ),
        checkColor: WidgetStateProperty.all(SkyColors.cloudWhite),
        side: const BorderSide(color: SkyColors.borderMedium, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),

      // ── Radio ──
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? SkyColors.dayBlue
              : SkyColors.textHint,
        ),
      ),

      // ── Slider ──
      sliderTheme: SliderThemeData(
        activeTrackColor: SkyColors.dayBlue,
        inactiveTrackColor: SkyColors.skyBlue,
        thumbColor: SkyColors.cloudWhite,
        overlayColor: const Color(0x1A4A9FD4),
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
        trackHeight: 3,
        valueIndicatorColor: SkyColors.dayBlue,
        valueIndicatorTextStyle: const TextStyle(
          color: SkyColors.cloudWhite,
          fontWeight: FontWeight.w600,
        ),
      ),

      // ── SnackBar ──
      snackBarTheme: SnackBarThemeData(
        backgroundColor: SkyColors.textPrimary,
        contentTextStyle: const TextStyle(
          color: SkyColors.textOnDark,
          fontSize: 14,
        ),
        actionTextColor: SkyColors.horizonBlue,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        behavior: SnackBarBehavior.floating,
        elevation: 4,
      ),

      // ── Dialog ──
      dialogTheme: DialogThemeData(
        backgroundColor: SkyColors.surfacePrimary,
        elevation: 8,
        shadowColor: const Color(0x1A4A9FD4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        titleTextStyle: const TextStyle(
          color: SkyColors.textPrimary,
          fontSize: 17,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.2,
        ),
        contentTextStyle: const TextStyle(
          color: SkyColors.textSecondary,
          fontSize: 14,
          height: 1.6,
        ),
      ),

      // ── BottomSheet ──
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: SkyColors.surfacePrimary,
        modalBackgroundColor: SkyColors.surfacePrimary,
        dragHandleColor: SkyColors.borderMedium,
        elevation: 0,
        modalElevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),

      // ── TabBar ──
      tabBarTheme: const TabBarThemeData(
        labelColor: SkyColors.deepBlue,
        unselectedLabelColor: SkyColors.textHint,
        indicatorColor: SkyColors.dayBlue,
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 14,
        ),
        dividerColor: SkyColors.borderLight,
      ),

      // ── Tooltip ──
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: SkyColors.textPrimary,
          borderRadius: BorderRadius.circular(8),
        ),
        textStyle: const TextStyle(color: SkyColors.textOnDark, fontSize: 12),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      ),

      // ── PopupMenu ──
      popupMenuTheme: PopupMenuThemeData(
        color: SkyColors.surfacePrimary,
        elevation: 4,
        shadowColor: const Color(0x1A4A9FD4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: SkyColors.borderLight, width: 1),
        ),
        textStyle: const TextStyle(color: SkyColors.textPrimary, fontSize: 14),
        iconColor: SkyColors.dayBlue,
      ),

      // ── Icons ──
      iconTheme: const IconThemeData(color: SkyColors.textSecondary, size: 22),
      primaryIconTheme: const IconThemeData(color: SkyColors.dayBlue, size: 22),

      // ── Text ──
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: SkyColors.textPrimary,
          fontWeight: FontWeight.w700,
          letterSpacing: -1.0,
        ),
        displayMedium: TextStyle(
          color: SkyColors.textPrimary,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
        displaySmall: TextStyle(
          color: SkyColors.textPrimary,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.3,
        ),
        headlineLarge: TextStyle(
          color: SkyColors.textPrimary,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.3,
        ),
        headlineMedium: TextStyle(
          color: SkyColors.textPrimary,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.2,
        ),
        headlineSmall: TextStyle(
          color: SkyColors.textPrimary,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: TextStyle(
          color: SkyColors.textPrimary,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.1,
        ),
        titleMedium: TextStyle(
          color: SkyColors.textPrimary,
          fontWeight: FontWeight.w500,
        ),
        titleSmall: TextStyle(
          color: SkyColors.textSecondary,
          fontWeight: FontWeight.w500,
        ),
        bodyLarge: TextStyle(color: SkyColors.textPrimary, height: 1.6),
        bodyMedium: TextStyle(color: SkyColors.textSecondary, height: 1.6),
        bodySmall: TextStyle(
          color: SkyColors.textHint,
          height: 1.5,
          fontSize: 12,
        ),
        labelLarge: TextStyle(
          color: SkyColors.textPrimary,
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
        labelMedium: TextStyle(
          color: SkyColors.textSecondary,
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
        labelSmall: TextStyle(color: SkyColors.textHint, fontSize: 11),
      ),
    );
  }

  // Force light always — weather apps are light
  static ThemeData get dark => light;
}

// ─────────────────────────────────────────────
//  SKY WEATHER — UI WIDGETS
// ─────────────────────────────────────────────

/// Condition types to drive weather-aware gradient/icon logic
enum WeatherCondition { clear, cloudy, rainy, snowy, stormy }

/// Full-screen gradient background that changes by weather condition
class SkyBackground extends StatelessWidget {
  final WeatherCondition condition;
  final Widget child;

  const SkyBackground({
    super.key,
    required this.condition,
    required this.child,
  });

  LinearGradient get _gradient {
    switch (condition) {
      case WeatherCondition.clear:
        return SkyColors.clearDayGradient;
      case WeatherCondition.cloudy:
        return SkyColors.overcastGradient;
      case WeatherCondition.rainy:
        return SkyColors.overcastGradient;
      case WeatherCondition.snowy:
        return SkyColors.snowGradient;
      case WeatherCondition.stormy:
        return SkyColors.overcastGradient;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(gradient: _gradient),
      child: child,
    );
  }
}

/// The main temperature hero — large number with feels-like sub
class SkyTempHero extends StatelessWidget {
  final String temperature; // e.g. "24"
  final String unit; // "°C" or "°F"
  final String feelsLike; // e.g. "Feels like 22°"
  final String condition; // e.g. "Partly Cloudy"

  const SkyTempHero({
    super.key,
    required this.temperature,
    required this.unit,
    required this.feelsLike,
    required this.condition,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              temperature,
              style: const TextStyle(
                fontSize: 96,
                fontWeight: FontWeight.w200,
                color: SkyColors.textPrimary,
                height: 1.0,
                letterSpacing: -4,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 18),
              child: Text(
                unit,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w300,
                  color: SkyColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
        Text(
          condition,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w400,
            color: SkyColors.textSecondary,
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          feelsLike,
          style: const TextStyle(
            fontSize: 13,
            color: Color.fromARGB(255, 95, 125, 145),
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

/// Frosted-glass-style weather card (white with subtle border)
class SkyCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final Color? color;
  final double? labelFontSize;
  final IconData? labelIcon;
  final Color? labelIconColor;
  final CrossAxisAlignment? crossAxisAlignment;
  final String? label; // optional small top label e.g. "HOURLY FORECAST"

  const SkyCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.label,
    this.labelIconColor,
    this.color,
    this.labelFontSize,
    this.labelIcon,
    this.crossAxisAlignment,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: padding ?? const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color ?? SkyColors.surfacePrimary.withOpacity(0.88),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: SkyColors.borderLight, width: 1),
          boxShadow: [
            BoxShadow(
              color: SkyColors.dayBlue.withOpacity(0.06),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (labelIcon != null) ...[
                  Icon(
                    labelIcon,
                    size: (labelFontSize ?? 11) + 2,
                    color: labelIconColor,
                  ),
                  const SizedBox(width: 6),
                ],

                Text(
                  label?.toUpperCase() ?? '',
                  style: TextStyle(
                    fontSize: labelFontSize ?? 11,
                    fontWeight: FontWeight.w600,
                    color: SkyColors.textHint,
                    letterSpacing: 1.0,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            child,
          ],
        ),
      ),
    );
  }
}

/// Single hourly forecast pill
class SkyHourChip extends StatelessWidget {
  final String time;
  final String temp;
  final IconData icon;
  final bool isNow;

  const SkyHourChip({
    super.key,
    required this.time,
    required this.temp,
    required this.icon,
    this.isNow = false,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: isNow ? SkyColors.dayBlue : SkyColors.surfaceTertiary,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isNow ? SkyColors.dayBlue : SkyColors.borderLight,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Text(
            time,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: isNow
                  ? SkyColors.cloudWhite.withOpacity(0.85)
                  : SkyColors.textHint,
            ),
          ),
          const SizedBox(height: 8),
          Icon(
            icon,
            size: 20,
            color: isNow ? SkyColors.cloudWhite : SkyColors.dayBlue,
          ),
          const SizedBox(height: 8),
          Text(
            temp,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isNow ? SkyColors.cloudWhite : SkyColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

/// Single stat tile — humidity, UV, wind, etc.
class SkyStatTile extends StatelessWidget {
  final String label;
  final String value;
  final String? unit;
  final IconData icon;
  final Color? iconColor;

  const SkyStatTile({
    super.key,
    required this.label,
    required this.value,
    this.unit,
    this.iconColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: SkyColors.surfaceSecondary,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: SkyColors.borderLight, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: iconColor),
              const SizedBox(width: 5),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  color: SkyColors.textHint,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                  color: SkyColors.textPrimary,
                  letterSpacing: -0.5,
                ),
              ),
              if (unit != null) ...[
                const SizedBox(width: 3),
                Text(
                  unit!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: SkyColors.textSecondary,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

/// Location header row
class SkyLocationHeader extends StatelessWidget {
  final String city;
  final String country;
  final VoidCallback? onSearchTap;

  const SkyLocationHeader({
    super.key,
    required this.city,
    required this.country,
    this.onSearchTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.location_on_outlined,
          size: 16,
          color: SkyColors.dayBlue,
        ),
        const SizedBox(width: 4),
        Text(
          '$city, $country',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: SkyColors.textPrimary,
            letterSpacing: -0.2,
          ),
        ),
        const Spacer(),
        if (onSearchTap != null)
          GestureDetector(
            onTap: onSearchTap,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: SkyColors.surfaceTertiary,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: SkyColors.borderLight),
              ),
              child: const Icon(
                Icons.search,
                size: 18,
                color: SkyColors.textSecondary,
              ),
            ),
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────

//  USAGE — main.dart
//
//  MaterialApp(
//    theme: SkyTheme.light,
//    themeMode: ThemeMode.light, // always light
//    home: const WeatherPage(),
//  )
//
//  EXAMPLE PAGE STRUCTURE:
//
//  Scaffold(
//    body: SkyBackground(
//      condition: WeatherCondition.clear,
//      child: SafeArea(
//        child: Padding(
//          padding: EdgeInsets.symmetric(horizontal: 20),
//          child: Column(children: [
//            SizedBox(height: 16),
//            SkyLocationHeader(city: 'Kozhikode', country: 'India'),
//            SizedBox(height: 40),
//            SkyTempHero(
//              temperature: '29',
//              unit: '°C',
//              condition: 'Mostly Sunny',
//              feelsLike: 'Feels like 32°',
//            ),
//            SizedBox(height: 40),
//            SkyCard(
//              label: 'Hourly Forecast',
//              child: Row(
//                mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                children: [
//                  SkyHourChip(time: 'Now', temp: '29°', icon: Icons.wb_sunny_outlined, isNow: true),
//                  SkyHourChip(time: '3pm', temp: '31°', icon: Icons.wb_sunny_outlined),
//                  SkyHourChip(time: '6pm', temp: '27°', icon: Icons.cloud_outlined),
//                  SkyHourChip(time: '9pm', temp: '24°', icon: Icons.nights_stay_outlined),
//                ],
//              ),
//            ),
//            SizedBox(height: 16),
//            GridView.count(
//              crossAxisCount: 2,
//              shrinkWrap: true,
//              crossAxisSpacing: 12,
//              mainAxisSpacing: 12,
//              childAspectRatio: 1.5,
//              physics: NeverScrollableScrollPhysics(),
//              children: [
//                SkyStatTile(label: 'Humidity',   value: '72', unit: '%',   icon: Icons.water_drop_outlined),
//                SkyStatTile(label: 'Wind',       value: '14', unit: 'km/h',icon: Icons.air),
//                SkyStatTile(label: 'UV Index',   value: '7',               icon: Icons.wb_sunny_outlined),
//                SkyStatTile(label: 'Visibility', value: '10', unit: 'km',  icon: Icons.visibility_outlined),
//              ],
//            ),
//          ]),
//        ),
//      ),
//    ),
//  )
// ─────────────────────────────────────────────
