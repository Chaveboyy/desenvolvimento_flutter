import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:primeiro_app_flutter/controllers/pessoa_controller.dart';
import 'package:primeiro_app_flutter/controllers/theme_controller.dart';
import 'package:primeiro_app_flutter/services/api_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> injector() async {
  final i = GetIt.instance;

  i.registerFactory(() => ApiClient(dio: Dio(), apiUrl: "http://10.0.2.2:3000"));

  i.registerSingleton<SharedPreferences>(await SharedPreferences.getInstance());

  i.registerSingleton<PessoaController>(
    PessoaController(apiClient: i<ApiClient>()),
  );

  i.registerSingleton<ThemeController>(
    ThemeController(sharedPreferences: i()),
  );
}
