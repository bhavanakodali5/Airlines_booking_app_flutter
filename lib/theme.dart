import 'package:flutter/material.dart';

class AppTheme {
  static final Color primary = Colors.indigo;
  static final Color accent = Colors.orangeAccent;

  static final ThemeData lightTheme = ThemeData(
    primarySwatch: Colors.indigo,
    colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.indigo).copyWith(secondary: accent),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
    ),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
}
