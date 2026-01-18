import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    // 🎨 Colore principale dell’app
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),

    scaffoldBackgroundColor: Colors.grey.shade100,

    // 🔹 AppBar
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      backgroundColor: Colors.indigo,
      foregroundColor: Colors.white,
      elevation: 0,
    ),

    // 🔹 Bottoni
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: const Size.fromHeight(70),
        backgroundColor: const Color.fromARGB(255, 72, 136, 12),
        foregroundColor: const Color.fromARGB(255, 242, 242, 242),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
      ),
    ),

    // 🔹 Campi di input
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.indigo, width: 2),
      ),
    ),
  );
}
