import 'package:material_ui/material_ui.dart';
import 'package:primeiro_app_flutter/models/pessoa.dart';
import 'package:primeiro_app_flutter/pages/home_page.dart';
import 'package:primeiro_app_flutter/pages/criar_pessoa_page.dart';
import 'package:primeiro_app_flutter/routes/routes.dart';

Map<String, WidgetBuilder> routes = {
  Routes.initialRoute: (BuildContext context) => HomePage(),
  Routes.criarPessoaPage: (BuildContext context) {
    final params =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final pessoa = params?["pessoa"]as Pessoa?;
    return CriarPessoaPage(pessoa: pessoa);
  },
};
