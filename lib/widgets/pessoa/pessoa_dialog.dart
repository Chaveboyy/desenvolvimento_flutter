import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';
import 'package:primeiro_app_flutter/controllers/pessoa_controller.dart';
import 'package:primeiro_app_flutter/extensions/extensions.dart';
import 'package:primeiro_app_flutter/models/pessoa.dart';
import 'package:primeiro_app_flutter/routes/routes.dart';
import 'package:primeiro_app_flutter/widgets/core/default_dialog_container.dart';

class PessoaDialog extends StatelessWidget {
  final Pessoa pessoa;
  const PessoaDialog({
    super.key,
    required this.pessoa,
  });

  @override
  Widget build(BuildContext context) {
    final pessoaController = GetIt.instance<PessoaController>();

    return AlertDialog(
      content: IntrinsicHeight(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Informações do Usuário',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black),
            ),
            SizedBox(height: 8),
            DefaultDialogContainer(child: Text('Id: ${pessoa.id}')),
            DefaultDialogContainer(child: Text('Nome: ${pessoa.nome}')),
            DefaultDialogContainer(
              child: Text('Peso: ${pessoa.peso.paraPeso()}'),
            ),
            DefaultDialogContainer(
              child: Text('Altura: ${pessoa.altura.paraAltura()}'),
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: () async {
                    await pessoaController.removerPessoa(pessoa);
                    if(context.mounted) Navigator.of(context).pop();
                  },
                  child: Text('Excluir', style: TextStyle(color: Colors.black)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  onPressed: () async {
                    Navigator.of(context).pushNamed(Routes.criarPessoaPage, arguments: {
                      "pessoa": pessoa,
                    });

                    // await pessoaController.removerPessoa(pessoa);
                    // if(context.mounted) Navigator.of(context).pop();
                  },
                  child: Text('Editar', style: TextStyle(color: Colors.black)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text('Fechar', style: TextStyle(color: Colors.black)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
