import 'package:flutter/material.dart';

class AppTheme {
  // 🌿 Colors (Green + White Theme)
  static const Color primaryGreen = Color(0xFF2E7D32);
  static const Color midGreen = Color(0xFF66BB6A);
  static const Color lightGreen = Color(0xFFE8F5E9);
  static const Color mintGreen = Color(0xFFDFF3E6);

  // ✅ Single theme object (NO lightTheme / darkTheme confusion)
  static final ThemeData theme = ThemeData(
    useMaterial3: true,

    primaryColor: primaryGreen,
    scaffoldBackgroundColor: Colors.white,

    colorScheme: const ColorScheme.light(
      primary: primaryGreen,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: primaryGreen,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryGreen,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    ),

    // ✅ FIXED (new Flutter versions require CardThemeData)
    cardTheme: const CardThemeData(
      color: Colors.white,
      elevation: 4,
      margin: EdgeInsets.all(8),
    ),
  );
}
