import 'package:flutter/material.dart';

import '../models/tarefa.dart';
import '../services/api_service.dart';

class EditarTarefaScreen extends StatefulWidget {
  final Tarefa tarefa;

  const EditarTarefaScreen({
    super.key,
    required this.tarefa,
  });

  @override
  State<EditarTarefaScreen> createState() => _EditarTarefaScreenState();
}

class _EditarTarefaScreenState extends State<EditarTarefaScreen> {
  final api = ApiService();

  late TextEditingController titulo;
  late TextEditingController descricao;

  late String status;

  bool salvando = false;

  @override
  void initState() {
    super.initState();

    titulo = TextEditingController(
      text: widget.tarefa.titulo,
    );

    descricao = TextEditingController(
      text: widget.tarefa.descricao,
    );

    status = widget.tarefa.status;
  }

  Future<void> salvar() async {
    setState(() {
      salvando = true;
    });

    try {
      await api.put(
        '/tarefas/${widget.tarefa.id}/responder'
        '?resposta=${widget.tarefa.resposta ?? ''}'
        '&status=$status',
        {},
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Tarefa atualizada!',
            ),
          ),
        );

        Navigator.pop(context, true);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Erro ao atualizar: $e',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          salvando = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Editar Tarefa'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: titulo,
              decoration: const InputDecoration(
                labelText: 'Título',
              ),
            ),
            const SizedBox(height: 16),
            TextField(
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
              items: const [
                DropdownMenuItem(
                  value: 'PENDENTE',
                  child: Text('PENDENTE'),
                ),
                DropdownMenuItem(
                  value: 'EM_ANDAMENTO',
                  child: Text('EM_ANDAMENTO'),
                ),
                DropdownMenuItem(
                  value: 'CONCLUIDA',
                  child: Text('CONCLUIDA'),
                ),
              ],
              onChanged: (value) {
                status = value ?? status;
              },
            ),
            const SizedBox(height: 30),
            FilledButton.icon(
              onPressed: salvando ? null : salvar,
              icon: salvando
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                    )
                  : const Icon(Icons.save),
              label: Text(
                salvando ? 'Salvando...' : 'Salvar Alterações',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
