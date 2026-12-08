import 'package:get_it/get_it.dart';
import 'package:primeiro_app_flutter/controllers/pessoa_controller.dart';
import 'package:primeiro_app_flutter/controllers/theme_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> injector() async {
  final i = GetIt.instance;

  i.registerSingleton<PessoaController>(PessoaController());
  i.registerSingleton<ThemeController>(ThemeController(
    sharedPreferences: await SharedPreferences.getInstance(),
    ),
  );
}
