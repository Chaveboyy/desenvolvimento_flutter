import 'package:material_ui/material_ui.dart';
import 'package:primeiro_app_flutter/models/criar_pessoa_dto.dart';
import 'package:primeiro_app_flutter/models/pessoa.dart';
import 'package:primeiro_app_flutter/services/api_client.dart';
import 'package:primeiro_app_flutter/states/messages_states.dart';

class PessoaController extends ChangeNotifier {
  // ignore: prefer_final_fields
  List<Pessoa> _pessoas = [];
  List<Pessoa> get pessoas => _pessoas;

  final ApiClient apiClient;

  ValueNotifier<MessagesStates> mensagemNotifier = ValueNotifier(
    IddleMessage(),
  );

  bool _loading = false;

  new({required this.apiClient});
  bool get loading => _loading;

  void listarPessoas() async {
    _loading = true;
    notifyListeners();
    try {
      await Future.delayed(Duration(seconds: 1));
      final pessoas = await apiClient.get();
      _pessoas = pessoas;
    } on Exception catch (_) {
      mensagemNotifier.value = ErrorMessage(
        message: "Ocorreu um erro ao buscar pessoas.",
      );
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
    } on Exception catch (_) {
      mensagemNotifier.value = ErrorMessage(
        message: 'Ocorreu um erro ao adicionar pessoa.',
      );
    }
  }

  Future<void> atualizarPessoa(Pessoa criarPessoa) async {
    try {
      final pessoa = await apiClient.put(criarPessoa);

      final pessoaIndex = _pessoas.indexWhere((e) => e.id == pessoa.id);

      _pessoas[pessoaIndex] = pessoa;

      mensagemNotifier.value = SucessMessage(
        message: 'Pessoa atualizada com sucesso.',
      );
    } on Exception catch (_) {
      mensagemNotifier.value = ErrorMessage(
        message: 'Ocorreu um erro ao atualizar pessoa.',
      );
    } finally {
      notifyListeners();
    }
  }

  Future<void> removerPessoa(Pessoa pessoa) async {
    try {
      await apiClient.delete(pessoa);
      _pessoas.remove(pessoa);
      mensagemNotifier.value = SucessMessage(
        message: 'Pessoa removida com sucesso.',
      );
    } on Exception catch (_) {
      mensagemNotifier.value = ErrorMessage(
        message: 'Ocorreu um erro ao remover pessoa.',
      );
    } finally {
      notifyListeners();
    }
  }
}
