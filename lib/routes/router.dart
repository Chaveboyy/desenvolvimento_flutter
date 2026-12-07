import 'package:material_ui/material_ui.dart';
import 'package:primeiro_app_flutter/pages/home_page.dart';
import 'package:primeiro_app_flutter/pages/criar_pessoa_page.dart';
import 'package:primeiro_app_flutter/routes/routes.dart';

Map<String, WidgetBuilder> routes = {
  Routes.initialRoute: (BuildContext context) => HomePage(),
  Routes.criarPessoaPage: (BuildContext context) => CriarPessoaPage(),
};
