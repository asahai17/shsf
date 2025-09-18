// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
// ignore: unused_import
import 'package:get/get.dart';

ThemeData themed(Color color) {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: color),
    inputDecorationTheme: InputDecorationTheme(
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: color, width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: color, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: color,
      thumbColor: color,
      overlayColor: color.withOpacity(0.2),
      inactiveTrackColor: color.withOpacity(0.3),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.all(color),

      trackColor: WidgetStateProperty.all(color.withOpacity(0.4)),
    ),
  );
}
