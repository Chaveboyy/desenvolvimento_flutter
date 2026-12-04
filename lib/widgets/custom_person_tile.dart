import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:primeiro_app_flutter/models/pessoa.dart';
import 'package:primeiro_app_flutter/widgets/custom_tile.dart';

class CustomPersonTile extends StatelessWidget {
  final Pessoa pessoa;
  const CustomPersonTile({
    super.key, 
    required this.pessoa
    });

  @override
  Widget build(BuildContext context) {
    return CustomTile(
        color: Colors.lightBlue,
        leading: Text('ID: ${pessoa.id}'),
        title: Text(pessoa.nome, style: TextStyle(fontSize: 20),),
        subTitle: Text('Altura: ${pessoa.altura} cm'),
        trailing: Text('Peso: ${pessoa.peso.toStringAsFixed(1)} kg'),

    );
  }
}
