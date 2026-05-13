import 'package:flutter/material.dart';

import '../models/tarefa.dart';
import '../services/api_service.dart';
import 'editar_tarefa_screen.dart';

class TarefasScreen extends StatefulWidget {
  const TarefasScreen({super.key});

  @override
  State<TarefasScreen> createState() => _TarefasScreenState();
}

class _TarefasScreenState extends State<TarefasScreen> {
  final api = ApiService();

  List<Tarefa> tarefas = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    carregarTarefas();
  }

  Future<void> concluirTarefa(Tarefa tarefa) async {
    try {
      await api.put(
        '/tarefas/${tarefa.id}/status?status=CONCLUIDA',
        {},
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Tarefa concluída com sucesso!',
            ),
          ),
        );

        carregarTarefas();
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Erro ao atualizar tarefa: $e',
          ),
        ),
      );
    }
  }

  Future<void> carregarTarefas() async {
    setState(() {
      loading = true;
    });

    try {
      final lista = await api.getList('/tarefas');

      tarefas = lista.map((e) => Tarefa.fromJson(e)).toList();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Erro ao carregar tarefas: $e',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }
  }

  Color corStatus(String status) {
    switch (status.toUpperCase()) {
      case 'CONCLUIDA':
        return Colors.green;

      case 'EM_ANDAMENTO':
        return Colors.orange;

      default:
        return Colors.blue;
    }
  }

  IconData iconeStatus(String status) {
    switch (status.toUpperCase()) {
      case 'CONCLUIDA':
        return Icons.check_circle;

      case 'EM_ANDAMENTO':
        return Icons.timelapse;

      default:
        return Icons.pending;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Minhas Tarefas'),
      ),
      body: loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : tarefas.isEmpty
              ? const Center(
                  child: Text(
                    'Nenhuma tarefa encontrada',
                    style: TextStyle(fontSize: 18),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: carregarTarefas,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: tarefas.length,
                    itemBuilder: (context, index) {
                      final tarefa = tarefas[index];

                      return Card(
                        clipBehavior: Clip.antiAlias,
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        margin: const EdgeInsets.only(
                          bottom: 18,
                        ),
                        child: InkWell(
                          onTap: () async {
                            final atualizado = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => EditarTarefaScreen(
                                  tarefa: tarefa,
                                ),
                              ),
                            );

                            if (atualizado == true) {
                              carregarTarefas();
                            }
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(18),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 22,
                                      backgroundColor: corStatus(
                                        tarefa.status,
                                      ).withAlpha(30),
                                      child: Icon(
                                        iconeStatus(
                                          tarefa.status,
                                        ),
                                        color: corStatus(
                                          tarefa.status,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            tarefa.titulo,
                                            style: const TextStyle(
                                              fontSize: 19,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(
                                            height: 4,
                                          ),
                                          Text(
                                            tarefa.status,
                                            style: TextStyle(
                                              color: corStatus(
                                                tarefa.status,
                                              ),
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(
                                            height: 8,
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 5,
                                            ),
                                            decoration: BoxDecoration(
                                              color:
                                                  Colors.purple.withAlpha(20),
                                              borderRadius:
                                                  BorderRadius.circular(
                                                30,
                                              ),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(
                                                  Icons.people,
                                                  size: 16,
                                                  color: Colors.purple[700],
                                                ),
                                                const SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  'Compartilhada',
                                                  style: TextStyle(
                                                    color: Colors.purple[700],
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 18),
                                Text(
                                  tarefa.descricao,
                                  style: TextStyle(
                                    color: Colors.grey[700],
                                    fontSize: 15,
                                    height: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 22),
                                Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade100,
                                    borderRadius: BorderRadius.circular(
                                      14,
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.person,
                                            size: 18,
                                          ),
                                          const SizedBox(
                                            width: 8,
                                          ),
                                          Expanded(
                                            child: Text(
                                              'Criador: ${tarefa.criador?.nome ?? 'Não informado'}',
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 14,
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 10,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.purple.withAlpha(15),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.share,
                                              color: Colors.purple[700],
                                              size: 20,
                                            ),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            Expanded(
                                              child: Text(
                                                'Compartilhado com ${tarefa.destinatario?.nome ?? 'Não informado'}',
                                                style: TextStyle(
                                                  color: Colors.purple[700],
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (tarefa.resposta != null &&
                                    tarefa.resposta!.isNotEmpty)
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      top: 18,
                                    ),
                                    child: Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.all(14),
                                      decoration: BoxDecoration(
                                        color: Colors.blue.shade50,
                                        borderRadius: BorderRadius.circular(
                                          14,
                                        ),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Resposta',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(
                                            height: 6,
                                          ),
                                          Text(
                                            tarefa.resposta!,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                const SizedBox(height: 20),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: FilledButton.icon(
                                    onPressed: tarefa.status == 'CONCLUIDA'
                                        ? null
                                        : () => concluirTarefa(
                                              tarefa,
                                            ),
                                    icon: const Icon(
                                      Icons.check,
                                    ),
                                    label: Text(
                                      tarefa.status == 'CONCLUIDA'
                                          ? 'Concluída'
                                          : 'Concluir',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}
