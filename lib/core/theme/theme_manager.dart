import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ==========================================================================
//  THEME MANAGER - Strict Premium Minimalist (Uber-like)
// ==========================================================================

class AppThemeManager {
  AppThemeManager._();
  static final AppThemeManager _instance = AppThemeManager._();
  static AppThemeManager get instance => _instance;

  final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(
    ThemeMode.system,
  );

  static ThemeData get lightTheme => _buildTheme(Brightness.light);
  static ThemeData get darkTheme => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final isLight = brightness == Brightness.light;
    final scheme = isLight ? AppColors.lightScheme : AppColors.darkScheme;
    final textColor = isLight ? AppColors.textPrimary : AppColors.white;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      fontFamily:
          AppText.fallbackFont, // Ensures Inter takes over for EN, Cairo for AR
      scaffoldBackgroundColor: scheme.surface,
      splashColor: Colors.transparent, // Disable ripples for cleaner feel
      highlightColor: Colors.transparent, // Disable highlights
      // Text Theme
      textTheme: TextTheme(
        displayLarge: AppText.display.withColor(textColor),
        displayMedium: AppText.s28ExtraBold.withColor(textColor),
        displaySmall: AppText.s24ExtraBold.withColor(textColor),
        headlineLarge: AppText.s20ExtraBold.withColor(textColor),
        headlineMedium: AppText.s18Bold.withColor(textColor),
        headlineSmall: AppText.s16Bold.withColor(textColor),
        titleLarge: AppText.s18Bold.withColor(textColor),
        titleMedium: AppText.s16SemiBold.withColor(textColor),
        titleSmall: AppText.s14SemiBold.withColor(textColor),
        bodyLarge: AppText.s16.withColor(textColor),
        bodyMedium: AppText.s14.withColor(textColor),
        bodySmall: AppText.s12.withColor(textColor),
        labelLarge: AppText.s14SemiBold.withColor(textColor),
        labelMedium: AppText.s12Medium.withColor(textColor),
        labelSmall: AppText.s12.withColor(textColor),
      ),

      // AppBar - Large and clean
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: textColor,
        elevation: 0,
        centerTitle: false, // Left-aligned looks more premium
        scrolledUnderElevation: 0,
        titleTextStyle: AppText.screenTitle.withColor(textColor),
        iconTheme: IconThemeData(color: textColor, size: 28),
      ),

      // Buttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          textStyle: AppText.buttonPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              16,
            ), // 16px is modern Apple/Uber standard
          ),
          minimumSize: const Size(double.infinity, 56), // Tall hitting area
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          elevation: 0,
          shadowColor: Colors.transparent, // ZERO shadow
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: scheme.surface,
          foregroundColor: textColor,
          textStyle: AppText.buttonSecondary,
          side: BorderSide(
            color: scheme.outline, // 1px light gray
            width: 1,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          minimumSize: const Size(double.infinity, 56),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          elevation: 0,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.textSecondary,
          textStyle: AppText.buttonSecondary,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        ),
      ),

      // Input (TextFormField)
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isLight
            ? AppColors.inputFill
            : AppColors.grey900, // Very subtle grey box
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ), // Deep padding
        hintStyle: AppText.s16.withColor(
          AppColors.textHint,
        ), // Consistent size with body
        labelStyle: AppText.s16Medium.withColor(AppColors.textSecondary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide:
              BorderSide.none, // ZERO visible border when unfocused (just fill)
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none, // Just the subtle gray fill
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: scheme.primary,
            width: 2,
          ), // High contrast focus
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.danger, width: 1.5),
        ),
      ),

      // Bottom Sheet
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        elevation: 0,
      ),

      // Card
      cardTheme: CardThemeData(
        color: scheme.surface,
        elevation: 0,
        shadowColor: Colors.transparent, // Minimal shadow removed entirely
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: scheme.outline, // 1px border only
            width: 1,
          ),
        ),
        margin: EdgeInsets.zero,
      ),

      // Divider
      dividerTheme: DividerThemeData(
        color: scheme.outline,
        thickness: 1,
        space: 1, // Doesn't create extra unseen gap
      ),

      // Bottom Navigation Bar
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: scheme.surface,
        selectedItemColor: scheme.primary,
        unselectedItemColor: AppColors.grey500,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: AppText.label.bold,
        unselectedLabelStyle: AppText.label,
      ),
    );
  }

  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('theme_mode');
    if (saved != null) {
      themeNotifier.value = ThemeMode.values.firstWhere(
        (m) => m.toString() == saved,
        orElse: () => ThemeMode.light,
      );
    } else {
      themeNotifier.value = ThemeMode.light;
    }
  }

  void setLightTheme() => _setMode(ThemeMode.light);
  void setDarkTheme() => _setMode(ThemeMode.dark);
  void setSystemTheme() => _setMode(ThemeMode.system);
  void toggleTheme() => _setMode(
    themeNotifier.value == ThemeMode.light ? ThemeMode.dark : ThemeMode.light,
  );

  void _setMode(ThemeMode mode) {
    themeNotifier.value = mode;
    _saveThemePreference(mode);
  }

  Future<void> _saveThemePreference(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme_mode', mode.toString());
  }

  void dispose() => themeNotifier.dispose();
}
