import 'package:material_ui/material_ui.dart';
import 'package:primeiro_app_flutter/models/criar_pessoa_dto.dart';
import 'package:primeiro_app_flutter/models/pessoa.dart';
import 'package:primeiro_app_flutter/services/api_client.dart';
import 'package:primeiro_app_flutter/states/messages_states.dart';

class PessoaController extends ChangeNotifier {
  // ignore: prefer_final_fields
  List<Pessoa> _pessoas = [];
  List<Pessoa> get pessoas => _pessoas;

  final apiClient = ApiClient();

  ValueNotifier<MessagesStates> mensagemNotifier = ValueNotifier(
    IddleMessage(),
  );

  bool _loading = false;
  bool get loading => _loading;

  void listarPessoas() async {
    _loading = true;
    notifyListeners();
    try {
      await Future.delayed(Duration(seconds: 1));
      final pessoas = await apiClient.get();
      _pessoas = pessoas;
      // ignore: unused_catch_clause
    } on Exception catch (error) {
      //Tratamento da excessão
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> adicionarPessoa(CriarPessoaDto criarPessoa) async {
    try {
      final pessoa = await apiClient.post(criarPessoa);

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

  Future<void> removerPessoa(Pessoa pessoa) async {
    try {
      await apiClient.delete(pessoa);
      _pessoas.remove(pessoa);
      mensagemNotifier.value = SucessMessage(
        message: 'Pessoa removida com sucesso.',
      );
    // ignore: empty_catches, unused_catch_clause
    } on Exception catch (error) {
    } finally {
      notifyListeners();
    }
  }
}
