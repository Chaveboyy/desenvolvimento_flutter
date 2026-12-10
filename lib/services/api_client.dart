import 'package:dio/dio.dart';
import 'package:primeiro_app_flutter/models/criar_pessoa_dto.dart';
import 'package:primeiro_app_flutter/models/pessoa.dart';

class ApiClient {
  final Dio dio;
  final String apiUrl;

  new({required this.dio, required this.apiUrl});

  //GET
  Future<List<Pessoa>> get() async {
    final request = await dio.get("$apiUrl/pessoas");

    if (request.statusCode == 200) {
      final data = request.data;

      final pessoasJson = data as List;

      return pessoasJson
          .map((pessoaJson) => Pessoa.fromJson(pessoaJson))
          .toList();
    }

    throw Exception("Status Code inválido");
  }

  //POST
  Future<Pessoa> post(CriarPessoaDto criarPessoa) async {
    final request = await dio.post(
      "$apiUrl/pessoas",
      data: criarPessoa.toJson(),
    );

    if (request.statusCode == 201) {
      return Pessoa.fromJson(request.data);
    }
    throw Exception("Status code inválido.");
  }

  //DELETE
  Future<void> delete(Pessoa pessoa) async {
    final request = await dio.delete("$apiUrl/pessoas/${pessoa.id}");

    if (request.statusCode != 200) {
      throw Exception("Status code inválido.");
    }
  }

  //PUT
  Future<Pessoa> put(Pessoa pessoa) async {
    final request = await dio.put(
      "$apiUrl/pessoas/${pessoa.id}",
      data: pessoa.toJson(),
    );
    if (request.statusCode == 200) {
      return Pessoa.fromJson(request.data);
    }
    throw Exception("Status code inválido.");
  }
}

// Map<String, dynamic> pessoaJson = {
//   "id": 1,
//   "nome": "Kauan Karpovicz",
//   "altura": 170,
//   "peso": 70,
// };

// final List<Map<String, dynamic>> lista = [pessoaJson];
