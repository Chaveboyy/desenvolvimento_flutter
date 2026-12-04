import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:primeiro_app_flutter/models/pessoa.dart';

class PessoaListTile extends StatefulWidget {
  final Pessoa pessoa;
  const PessoaListTile({super.key, required this.pessoa});

  @override
  State<PessoaListTile> createState() => _PessoaListTileState();
}

class _PessoaListTileState extends State<PessoaListTile> {

  void initState() {
    print('Iniciando pessoa: ${widget.pessoa.id}');
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color.fromARGB(255, 148, 155, 160),
      child: ListTile(
        leading: Text('ID: ${widget.pessoa.id}'),
        title: Text('Nome: ${widget.pessoa.nome}'),
        subtitle: Text('Altura: ${widget.pessoa.altura} cm'),
        trailing: Text('Peso: ${widget.pessoa.peso.toStringAsFixed(1)} kg'),
      ),
    );
  }

@override
void dispose() {
      print('Removendo pessoa: ${widget.pessoa.id}');
      super.dispose();
  }
}