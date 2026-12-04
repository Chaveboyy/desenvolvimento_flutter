import 'package:flutter/widgets.dart';
import 'package:primeiro_app_flutter/mock/gerar_pessoas.dart';
import 'package:primeiro_app_flutter/widgets/custom_person_tile.dart';

class ListaPessoa extends StatelessWidget {
  const ListaPessoa({super.key});

  @override
  Widget build(BuildContext context) {
    final pessoas = gerarPessoas(20);

    return ListView.builder(
      itemCount: pessoas.length,
      itemBuilder: (context, index) {
        return CustomPersonTile(pessoa: pessoas[index]);
      },
    );
  }
}