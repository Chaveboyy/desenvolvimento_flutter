import 'package:dio/dio.dart';
import 'package:primeiro_app_flutter/models/pessoa.dart';

class ApiClient {
  final Dio dio = Dio();

  Future<List<Pessoa>> get() async {
    final request = await dio.get("http://100.122.125.144:3000/pessoas");

    if (request.statusCode == 200) {
      final data = request.data;

      final pessoasJson = data as List;

      return pessoasJson
          .map(
            (pessoaJson) => Pessoa(
              id: pessoaJson["id"],
              nome: pessoaJson["nome"],
              altura: pessoaJson["altura"],
              peso: pessoaJson["peso"],
            ),
          )
          .toList();
    }

    throw Exception("Status Code inválido");
  }
}

// Map<String, dynamic> pessoaJson = {
//   "id": 1,
//   "nome": "Kauan Karpovicz",
//   "altura": 170,
//   "peso": 70,
// };

// final List<Map<String, dynamic>> lista = [pessoaJson];
