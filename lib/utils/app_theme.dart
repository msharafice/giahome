import 'package:flutter/material.dart';

class AppTheme {
  // ==================== Light Theme ====================
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    useMaterial3: true,

    scaffoldBackgroundColor: const Color(0xFFC2DEB8),

    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF2D6A4F),
      brightness: Brightness.light,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF2D6A4F),
      foregroundColor: Color(0xFFF5E6A9),
      centerTitle: true,
      elevation: 0,
    ),

    cardColor: const Color(0xFFF1F6EE),

    iconTheme: const IconThemeData(
      color: Color(0xFF2D6A4F),
    ),

    textTheme: const TextTheme(
      titleLarge: TextStyle(
        color: Color(0xFF1B4332),
        fontWeight: FontWeight.bold,
      ),
      bodyLarge: TextStyle(
        color: Color(0xFF1B4332),
      ),
      bodyMedium: TextStyle(
        color: Colors.black87,
      ),
    ),

    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: const Color(0xFF2D6A4F),
      indicatorColor: const Color(0xFFF5E6A9),

      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const TextStyle(
            color: Color(0xFFF5E6A9),
            fontWeight: FontWeight.bold,
          );
        }

        return const TextStyle(
          color: Color(0xFF95D5B2),
        );
      }),
    ),
  );

  // ==================== Dark Theme ====================
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,

    scaffoldBackgroundColor: const Color(0xFF081C15),

    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF2D6A4F),
      brightness: Brightness.dark,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1B4332),
      foregroundColor: Color(0xFF95D5B2),
      centerTitle: true,
      elevation: 0,
    ),

    cardColor: const Color(0xFF2D2D2D),

    iconTheme: const IconThemeData(
      color: Color(0xFF95D5B2),
    ),

    textTheme: const TextTheme(
      titleLarge: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
      bodyLarge: TextStyle(
        color: Colors.white,
      ),
      bodyMedium: TextStyle(
        color: Colors.white70,
      ),
    ),

    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: const Color(0xFF1B4332),
      indicatorColor: const Color(0xFF2D6A4F),

      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const TextStyle(
            color: Color(0xFF95D5B2),
            fontWeight: FontWeight.bold,
          );
        }

        return const TextStyle(
          color: Colors.white70,
        );
      }),
    ),
  );
}