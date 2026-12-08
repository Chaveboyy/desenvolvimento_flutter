import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';
import 'package:primeiro_app_flutter/controllers/theme_controller.dart';
import 'package:primeiro_app_flutter/routes/router.dart';
import 'package:primeiro_app_flutter/routes/routes.dart';
import 'package:primeiro_app_flutter/themes/themes.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final themeController = GetIt.instance<ThemeController>();
  @override
  void initState() {
    super.initState();
    themeController.getTheme();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeController,
      builder: (context, child) {
        return MaterialApp(
          initialRoute: Routes.initialRoute,
          routes: routes,
          title: 'Flutter Demo',
          theme: themeController.darkTheme == false ? lightTheme : darkTheme,
        );
      },
    );
  }
}
