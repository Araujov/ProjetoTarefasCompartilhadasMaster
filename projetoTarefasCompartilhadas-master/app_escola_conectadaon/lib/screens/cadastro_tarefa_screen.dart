import 'package:flutter/material.dart';

import '../models/tarefa.dart';
import '../models/usuario.dart';
import '../services/api_service.dart';

class CadastroTarefaScreen extends StatefulWidget {
  const CadastroTarefaScreen({super.key});

  @override
  State<CadastroTarefaScreen> createState() => _CadastroTarefaScreenState();
}

class _CadastroTarefaScreenState extends State<CadastroTarefaScreen> {
  final _formKey = GlobalKey<FormState>();

  final titulo = TextEditingController();
  final descricao = TextEditingController();

  String status = 'PENDENTE';

  Usuario? destinatarioSelecionado;

  List<Usuario> usuarios = [];

  final api = ApiService();

  bool loading = true;
  bool saving = false;

  static const statusList = [
    'PENDENTE',
    'EM_ANDAMENTO',
    'CONCLUIDA',
  ];

  @override
  void initState() {
    super.initState();
    carregarUsuarios();
  }

  Future<void> carregarUsuarios() async {
    setState(() => loading = true);

    try {
      final lista = await api.getList('/usuarios');

      usuarios = lista.map((e) => Usuario.fromJson(e)).toList();
    } catch (_) {
      usuarios = [];
    } finally {
      if (mounted) {
        setState(() => loading = false);
      }
    }
  }

  Future<void> salvar() async {
    if (!_formKey.currentState!.validate()) return;

    if (destinatarioSelecionado == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Selecione um destinatário',
          ),
        ),
      );

      return;
    }

    setState(() => saving = true);

    try {
      await api.post(
        '/tarefas',
        Tarefa(
          titulo: titulo.text,
          descricao: descricao.text,
          resposta: '',
          status: status,
          criador: Usuario(
            id: 1,
            nome: 'João',
            email: 'joao@email.com',
          ),
          destinatario: destinatarioSelecionado,
        ).toJson(),
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Tarefa criada com sucesso!',
            ),
          ),
        );

        Navigator.pop(context);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Erro ao salvar tarefa: $e',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nova Tarefa'),
      ),
      body: loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    TextFormField(
                      controller: titulo,
                      decoration: const InputDecoration(
                        labelText: 'Título da tarefa',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Informe o título';
                        }

                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: descricao,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        labelText: 'Descrição',
                      ),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      initialValue: status,
                      decoration: const InputDecoration(
                        labelText: 'Status',
                      ),
                      items: statusList
                          .map(
                            (item) => DropdownMenuItem(
                              value: item,
                              child: Text(item),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          status = value ?? status;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<Usuario>(
                      initialValue: destinatarioSelecionado,
                      decoration: const InputDecoration(
                        labelText: 'Destinatário',
                      ),
                      items: usuarios
                          .map(
                            (u) => DropdownMenuItem(
                              value: u,
                              child: Text(u.nome),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          destinatarioSelecionado = value;
                        });
                      },
                    ),
                    const SizedBox(height: 24),
                    FilledButton.icon(
                      onPressed: saving ? null : salvar,
                      icon: saving
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                          : const Icon(Icons.save),
                      label: Text(
                        saving ? 'Salvando...' : 'Criar Tarefa',
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
