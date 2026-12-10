import 'package:material_ui/material_ui.dart';
import 'package:primeiro_app_flutter/extensions/extensions.dart';
import 'package:primeiro_app_flutter/models/pessoa.dart';
import 'package:primeiro_app_flutter/widgets/core/custom_tile.dart';
import 'package:primeiro_app_flutter/widgets/pessoa/pessoa_dialog.dart';

class CustomPersonTile extends StatelessWidget {
  final Pessoa pessoa;
  const CustomPersonTile({
    super.key,
    required this.pessoa,
  });

  @override
  Widget build(BuildContext context) {
    return CustomTile(
      onTap: () {
        showDialog(
          barrierDismissible: false,
          context: context,
          builder: (context) {
            return PessoaDialog(pessoa: pessoa,);
          },
        );
      },
      color: Theme.of(context).primaryColor,
      leading: Text('ID: ${pessoa.id}'),
      title: Text(pessoa.nome, style: TextStyle(fontSize: 20)),
      subTitle: Text('Altura: ${pessoa.altura.paraAltura()}'),
      trailing: Text('Peso: ${pessoa.peso.toStringAsFixed(1)} kg'),
    );
  }
}
