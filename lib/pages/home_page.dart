import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';
import 'package:primeiro_app_flutter/controllers/pessoa_controller.dart';
import 'package:primeiro_app_flutter/controllers/theme_controller.dart';
import 'package:primeiro_app_flutter/routes/routes.dart';
import 'package:primeiro_app_flutter/states/messages_states.dart';
import 'package:primeiro_app_flutter/widgets/pessoa/lista_pessoas.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final pessoaController = GetIt.instance<PessoaController>();
  final ThemeController themeController = GetIt.instance<ThemeController>();

  @override
  void initState() {
    pessoaController.listarPessoas();
    themeController.mensagemNotifier.addListener(_onThemeMensagem);
    pessoaController.mensagemNotifier.addListener(_onPessoaMensagem);
    super.initState();
  }

  void _onPessoaMensagem() {
    // ignore: avoid_print
    print(pessoaController.mensagemNotifier.value);
    ScaffoldMessenger.of(context).clearSnackBars();
    final value = pessoaController.mensagemNotifier.value;

    if (value is SucessMessage) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.green, content: Text(value.message)),
      );
    } else if (value is ErrorMessage) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.red, content: Text(value.message)),
      );
    }
  }

  void _onThemeMensagem() {
    // ignore: avoid_print
    print(themeController.mensagemNotifier.value);
    ScaffoldMessenger.of(context).clearSnackBars();
    final value = themeController.mensagemNotifier.value;

    if (value is SucessMessage) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.green, content: Text(value.message)),
      );
    } else if (value is ErrorMessage) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.red, content: Text(value.message)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text('Tema escuro'),
            Switch(
              value: themeController.darkTheme,
              onChanged: (value) {
                themeController.toggleTheme(value);
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(title: Text('Lista de Colaboradores')),
      body: ListenableBuilder(
        listenable: pessoaController,
        builder: (context, child) {
          if (pessoaController.loading) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListaPessoa(pessoas: pessoaController.pessoas),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed(Routes.criarPessoaPage);
        },
        child: Icon(Icons.add, color: Theme.of(context).iconTheme.color,),
      ),
    );
  }

  @override
  void dispose() {
    pessoaController.mensagemNotifier.removeListener(_onPessoaMensagem);
    themeController.mensagemNotifier.removeListener(_onThemeMensagem);

    super.dispose();
  }
}
