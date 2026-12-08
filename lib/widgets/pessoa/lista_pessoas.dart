import 'package:flutter/widgets.dart';
import 'package:primeiro_app_flutter/models/pessoa.dart';
import 'package:primeiro_app_flutter/widgets/pessoa/custom_person_tile.dart';

class ListaPessoa extends StatelessWidget {
  final List<Pessoa> pessoas;
  const ListaPessoa({
    super.key,
    required this.pessoas,
  });

  @override
  Widget build(BuildContext context) {
    if (pessoas.isEmpty) {
      return Center(
        child: Text(
          'Nenhuma pessoa cadastrada',
          style: TextStyle(fontSize: 20),
        ),
      );
    }
    return ListView.builder(
      itemCount: pessoas.length,
      itemBuilder: (context, index) {
        return CustomPersonTile(
          pessoa: pessoas[index],
        );
      },
    );
  }
}
