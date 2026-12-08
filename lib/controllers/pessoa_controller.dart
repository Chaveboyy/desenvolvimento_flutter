import 'package:material_ui/material_ui.dart';
import 'package:primeiro_app_flutter/models/criar_pessoa_dto.dart';
import 'package:primeiro_app_flutter/models/pessoa.dart';

class PessoaController extends ChangeNotifier {
  // ignore: prefer_final_fields
  List<Pessoa> _pessoas = [];
  List<Pessoa> get pessoas => _pessoas;

  void adicionarPessoa(CriarPessoaDto criarPessoa) {
    final pessoa = Pessoa(
      id: _pessoas.length + 1,
      nome: criarPessoa.nome,
      altura: criarPessoa.altura,
      peso: criarPessoa.peso,
    );

    _pessoas.add(pessoa);
    notifyListeners();
  }

  void removerPessoa(Pessoa pessoa) {
    _pessoas.remove(pessoa);
    notifyListeners();
  }
}
