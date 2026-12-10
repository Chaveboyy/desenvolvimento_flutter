import 'package:material_ui/material_ui.dart';

final lightTheme = ThemeData(
  primaryColor: Colors.red,
  useMaterial3: false,
  appBarTheme: AppBarTheme(backgroundColor: Colors.red),
  colorScheme: .fromSeed(seedColor: Colors.red),
  textTheme: TextTheme(
    bodyMedium: TextStyle(color: Colors.white),
    titleMedium: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
  ),
  iconTheme: IconThemeData(color: Colors.white),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: Colors.red,
  ),
);

final darkTheme = ThemeData.dark(useMaterial3: false).copyWith(
  primaryColor: Colors.red,
  appBarTheme: AppBarTheme(backgroundColor: Colors.red),
  iconTheme: IconThemeData(color: Colors.white),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: Colors.red),

);
