import 'package:material_ui/material_ui.dart';

final lightTheme = ThemeData(
  useMaterial3: false,
  colorScheme: .fromSeed(seedColor: Colors.red),
  textTheme: TextTheme(
    bodyMedium: TextStyle(color: Colors.black),
    titleMedium: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    ),
  ),
);

final darkTheme = ThemeData.dark(
  useMaterial3: false,
).copyWith(
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.red,
  ),

  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: Colors.red
  ),
);
