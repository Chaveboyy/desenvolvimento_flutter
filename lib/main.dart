import 'package:material_ui/material_ui.dart';
import 'package:primeiro_app_flutter/routes/router.dart';
import 'package:primeiro_app_flutter/routes/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: Routes.initialRoute,
      routes: routes,
      title: 'Flutter Demo',
      theme: ThemeData(
        useMaterial3: false,
        colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 255, 0, 0)),
        textTheme: TextTheme(
          bodyMedium: TextStyle(color: const Color.fromARGB(255, 0, 0, 0)),
          titleMedium: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          )
        )
      ),
    );
  }
}
