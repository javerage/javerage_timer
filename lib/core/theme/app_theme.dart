import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// The `AppTheme` class in Dart defines a method to retrieve a theme with Material3 design and a custom
/// color scheme.
class AppTheme {
  ThemeData getTheme() => ThemeData(
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00D9F5),
          brightness: Brightness.light,
        ),
      );
}