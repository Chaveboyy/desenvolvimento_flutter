import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';
import 'package:primeiro_app_flutter/controllers/pessoa_controller.dart';
import 'package:primeiro_app_flutter/models/criar_pessoa_dto.dart';
import 'package:primeiro_app_flutter/models/pessoa.dart';

class CriarPessoaPage extends StatefulWidget {
  final Pessoa? pessoa;
  const CriarPessoaPage({super.key, required this.pessoa});

  @override
  State<CriarPessoaPage> createState() => _CriarPessoaPageState();
}

class _CriarPessoaPageState extends State<CriarPessoaPage> {
  final gap = SizedBox(height: 16);
  final nomeController = TextEditingController();
  final pesoController = TextEditingController();
  final alturaController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final pessoaController = GetIt.instance<PessoaController>();
  bool isEditing = false;

  @override
  void initState() {
    if (widget.pessoa != null) {
      // ignore: avoid_print
      print("Pessoa: ${widget.pessoa!.toJson()}");
      isEditing = true;
      Pessoa pessoa = widget.pessoa!;
      nomeController.text = pessoa.nome;
      pesoController.text = pessoa.peso.toString();
      alturaController.text = pessoa.altura.toString();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cadastro de Usuário')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value?.isEmpty == true) {
                    return 'Por favor, preencha o nome.';
                  }
                  final nomeCompleto = value!.split(' ');

                  if (nomeCompleto.length < 2) {
                    return 'Por Favor, preencha o nome completo.';
                  }
                  return null;
                },
                controller: nomeController,
                decoration: InputDecoration(
                  label: Text('Nome completo'),
                  border: OutlineInputBorder(),
                ),
              ),
              gap,
              TextFormField(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d+[.]?\d{0,1}')),
                ],
                validator: (value) {
                  if (value?.isEmpty == true) {
                    return 'Por favor, preencha o peso.';
                  }
                  return null;
                },
                controller: pesoController,
                decoration: InputDecoration(
                  label: Text('Peso'),
                  border: OutlineInputBorder(),
                  suffix: Text('Kg'),
                ),
              ),
              gap,
              TextFormField(
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value?.isEmpty == true) {
                    return 'Por favor, preencha a altura.';
                  }
                  return null;
                },
                controller: alturaController,
                decoration: InputDecoration(
                  label: Text('Altura'),
                  border: OutlineInputBorder(),
                  suffix: Text('Cm'),
                ),
              ),
              gap,
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        if (formKey.currentState?.validate() == true) {
                          if (!isEditing) {
                            // ignore: unused_local_variable
                            final criarPessoa = CriarPessoaDto(
                              nome: nomeController.text,
                              altura: int.parse(alturaController.text),
                              peso: double.parse(pesoController.text),
                            );

                            await pessoaController.adicionarPessoa(criarPessoa);
                          } else {
                            // ignore: unused_local_variable
                            final pessoaAtualizada = widget.pessoa!.copyWith(
                              nome: nomeController.text,
                              altura: int.parse(alturaController.text),
                              peso: double.parse(pesoController.text),
                            );

                            await pessoaController.atualizarPessoa(
                              pessoaAtualizada,
                            );
                          }
                          if (context.mounted) Navigator.of(context).pop();
                        }
                      },
                      child: Text('Salvar'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    nomeController.dispose();
    pesoController.dispose();
    alturaController.dispose();
    super.dispose();
  }
}
