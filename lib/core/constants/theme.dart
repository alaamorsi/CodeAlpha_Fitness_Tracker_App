import 'package:fitness_tracker_app/core/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const String appFontFamily = 'OutFit';

/// Side padding shared by every screen.
const double screenPadding = 20.0;
const double cardRadius = 20.0;
const double controlRadius = 14.0;

const SystemUiOverlayStyle appOverlayStyle = SystemUiOverlayStyle(
  statusBarColor: Colors.transparent,
  statusBarIconBrightness: Brightness.light,
  statusBarBrightness: Brightness.dark,
  systemNavigationBarColor: backgroundColor,
  systemNavigationBarIconBrightness: Brightness.light,
);

TextStyle _style(double size, FontWeight weight,
        {double height = 1.3, double spacing = 0, Color color = textColor}) =>
    TextStyle(
      fontFamily: appFontFamily,
      fontSize: size,
      fontWeight: weight,
      height: height,
      letterSpacing: spacing,
      color: color,
    );

final TextTheme appTextTheme = TextTheme(
  displayLarge: _style(104, FontWeight.w700, height: 0.95, spacing: -4),
  displayMedium: _style(64, FontWeight.w700, height: 1.0, spacing: -2),
  displaySmall: _style(40, FontWeight.w700, height: 1.05, spacing: -1),
  headlineLarge: _style(34, FontWeight.w700, height: 1.08, spacing: -0.8),
  headlineMedium: _style(28, FontWeight.w700, height: 1.1, spacing: -0.5),
  headlineSmall: _style(22, FontWeight.w700, height: 1.2, spacing: -0.3),
  titleLarge: _style(20, FontWeight.w700, height: 1.2, spacing: -0.2),
  titleMedium: _style(17, FontWeight.w500, height: 1.25),
  titleSmall: _style(15, FontWeight.w500, height: 1.25),
  bodyLarge: _style(16, FontWeight.w400, height: 1.5),
  bodyMedium: _style(15, FontWeight.w400, height: 1.45, color: mutedTextColor),
  bodySmall: _style(13, FontWeight.w400, height: 1.4, color: mutedTextColor),
  labelLarge: _style(17, FontWeight.w700, height: 1.2),
  labelMedium: _style(13, FontWeight.w500, height: 1.2),
);

OutlineInputBorder _inputBorder(Color color, [double width = 1]) =>
    OutlineInputBorder(
      borderRadius: BorderRadius.circular(controlRadius),
      borderSide: BorderSide(color: color, width: width),
    );

ThemeData buildAppTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    fontFamily: appFontFamily,
    scaffoldBackgroundColor: backgroundColor,
    colorScheme: const ColorScheme.dark(
      primary: mainColor,
      onPrimary: onMainColor,
      secondary: mainColor,
      onSecondary: onMainColor,
      surface: backgroundColor,
      onSurface: textColor,
      error: dangerColor,
      onError: backgroundColor,
      outline: lineColor,
    ),
    textTheme: appTextTheme,
    appBarTheme: const AppBarTheme(
      backgroundColor: backgroundColor,
      foregroundColor: textColor,
      elevation: 0.0,
      scrolledUnderElevation: 0.0,
      systemOverlayStyle: appOverlayStyle,
    ),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: mainColor,
      selectionColor: Color(0x55D7FF3E),
      selectionHandleColor: mainColor,
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: mainColor,
      linearTrackColor: surfaceHighColor,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surfaceColor,
      hintStyle: appTextTheme.bodyLarge!.copyWith(color: mutedTextColor),
      errorStyle: appTextTheme.bodySmall!.copyWith(color: dangerColor),
      prefixIconColor: mutedTextColor,
      suffixIconColor: mutedTextColor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      enabledBorder: _inputBorder(lineColor),
      focusedBorder: _inputBorder(mainColor, 1.5),
      errorBorder: _inputBorder(dangerColor),
      focusedErrorBorder: _inputBorder(dangerColor, 1.5),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: surfaceHighColor,
      surfaceTintColor: Colors.transparent,
      textStyle: appTextTheme.titleSmall,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(controlRadius),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: surfaceHighColor,
      contentTextStyle: appTextTheme.titleSmall,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(controlRadius),
      ),
    ),
  );
}
