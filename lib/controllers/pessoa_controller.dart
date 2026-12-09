import 'package:material_ui/material_ui.dart';
import 'package:primeiro_app_flutter/models/criar_pessoa_dto.dart';
import 'package:primeiro_app_flutter/models/pessoa.dart';
import 'package:primeiro_app_flutter/states/messages_states.dart';

class PessoaController extends ChangeNotifier {
  // ignore: prefer_final_fields
  List<Pessoa> _pessoas = [];
  List<Pessoa> get pessoas => _pessoas;

  ValueNotifier<MessagesStates> mensagemNotifier = ValueNotifier(
    IddleMessage(),
  );

  void adicionarPessoa(CriarPessoaDto criarPessoa) {
    try {
      final pessoa = Pessoa(
        id: _pessoas.length + 1,
        nome: criarPessoa.nome,
        altura: criarPessoa.altura,
        peso: criarPessoa.peso,
      );

      _pessoas.add(pessoa);
      mensagemNotifier.value = SucessMessage(
        message: 'Pessoa adicionada com sucesso.',
      );
      notifyListeners();
    // ignore: unused_catch_clause
    } on Exception catch (error) {
      mensagemNotifier.value = ErrorMessage(
        message: 'Ocorreu um erro ao adicionar pessoa.',
      );
    }
  }

  void removerPessoa(Pessoa pessoa) {
    _pessoas.remove(pessoa);
    mensagemNotifier.value = SucessMessage(
      message: 'Pessoa removida com sucesso.',
    );
    notifyListeners();
  }
}
