import 'package:material_ui/material_ui.dart';
import 'package:primeiro_app_flutter/extensions/extensions.dart';
import 'package:primeiro_app_flutter/routes/routes.dart';
import 'package:primeiro_app_flutter/widgets/lista_pessoas.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('App Bugadinho')),
      body: ListaPessoa(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: () {
          context.pushNamed(Routes.criarPessoaPage);
        },
          // Navigator.of(context).pushAndRemoveUntil(
          //   MaterialPageRoute(
          //     builder: (context) {
          //       return NovaPagina();
          //     },
          //   ),
          //   (route) => false,
        
        child: Icon(Icons.navigate_next),
      ),
    );
  }
}
