import 'package:flutter/material.dart';

const _teal = Color(0xFF00897B);
const _rounded = RoundedRectangleBorder(
  borderRadius: BorderRadius.all(Radius.circular(8)),
);

class DoctorAvatar extends StatelessWidget {
  const DoctorAvatar({super.key});

  @override
  Widget build(BuildContext context) => const CircleAvatar(
    backgroundColor: _teal,
    foregroundColor: Colors.white,
    child: Icon(Icons.medical_services_outlined),
  );
}

ThemeData buildTheme() {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: _teal,
      primary: _teal,
      onPrimary: Colors.white,
      error: Colors.red,
    ),
    scaffoldBackgroundColor: const Color(0xFFF5F5F5),
    appBarTheme: const AppBarThemeData(
      backgroundColor: _teal,
      foregroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
    ),
    cardTheme: const CardThemeData(
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      margin: EdgeInsets.zero,
      shape: _rounded,
      clipBehavior: Clip.antiAlias,
    ),
    listTileTheme: const ListTileThemeData(
      titleTextStyle: TextStyle(
        color: Colors.black87,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
      subtitleTextStyle: TextStyle(fontSize: 14, color: Color(0xFF757575)),
    ),
    textTheme: const TextTheme(
      headlineSmall: TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold),
      headlineMedium: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(fontSize: 16.0),
      bodyMedium: TextStyle(fontSize: 14.0),
    ),
    inputDecorationTheme: const InputDecorationThemeData(
      errorStyle: TextStyle(color: Colors.red),
      border: OutlineInputBorder(),
      contentPadding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _teal,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 48),
        fixedSize: const Size.fromHeight(48),
        shape: _rounded,
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        textStyle: const TextStyle(fontSize: 16.0),
      ),
    ),
  );
}
