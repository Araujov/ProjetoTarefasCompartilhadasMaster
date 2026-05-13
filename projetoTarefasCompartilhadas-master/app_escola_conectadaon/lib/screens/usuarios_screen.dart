import 'package:flutter/material.dart';

import '../models/usuario.dart';
import '../services/api_service.dart';

class UsuariosScreen extends StatefulWidget {
  const UsuariosScreen({super.key});

  @override
  State<UsuariosScreen> createState() =>
      _UsuariosScreenState();
}

class _UsuariosScreenState
    extends State<UsuariosScreen> {

  final api = ApiService();

  List<Usuario> usuarios = [];

  bool loading = true;

  final nomeController =
      TextEditingController();

  final emailController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    carregarUsuarios();
  }

  Future<void> carregarUsuarios() async {

    setState(() {
      loading = true;
    });

    try {

      final lista =
          await api.getList('/usuarios');

      usuarios = lista
          .map((e) => Usuario.fromJson(e))
          .toList();

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Erro ao carregar usuários: $e',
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

  Future<void> salvarUsuario() async {

    try {

      await api.post(
        '/usuarios',

        {
          'nome': nomeController.text,
          'email': emailController.text,
        },
      );

      if (mounted) {

        Navigator.pop(context);

        nomeController.clear();
        emailController.clear();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Usuário cadastrado!',
            ),
          ),
        );

        carregarUsuarios();
      }

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Erro ao salvar usuário: $e',
          ),
        ),
      );
    }
  }

  void abrirModalUsuario() {

    showModalBottomSheet(

      context: context,

      isScrollControlled: true,

      builder: (_) {

        return Padding(

          padding: EdgeInsets.only(

            left: 20,
            right: 20,
            top: 20,

            bottom:
                MediaQuery.of(context)
                    .viewInsets
                    .bottom + 20,
          ),

          child: Column(

            mainAxisSize: MainAxisSize.min,

            children: [

              const Text(

                'Novo Usuário',

                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              TextField(

                controller: nomeController,

                decoration: const InputDecoration(
                  labelText: 'Nome',
                ),
              ),

              const SizedBox(height: 16),

              TextField(

                controller: emailController,

                decoration: const InputDecoration(
                  labelText: 'Email',
                ),
              ),

              const SizedBox(height: 24),

              FilledButton.icon(

                onPressed: salvarUsuario,

                icon: const Icon(Icons.save),

                label: const Text(
                  'Salvar Usuário',
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Usuários'),
      ),

      floatingActionButton:
          FloatingActionButton(

        onPressed: abrirModalUsuario,

        child: const Icon(Icons.add),
      ),

      body: loading

          ? const Center(
              child: CircularProgressIndicator(),
            )

          : usuarios.isEmpty

              ? const Center(
                  child: Text(
                    'Nenhum usuário cadastrado',
                  ),
                )

              : RefreshIndicator(

                  onRefresh: carregarUsuarios,

                  child: ListView.builder(

                    padding:
                        const EdgeInsets.all(16),

                    itemCount: usuarios.length,

                    itemBuilder: (context, index) {

                      final usuario =
                          usuarios[index];

                      return Card(

                        margin:
                            const EdgeInsets.only(
                          bottom: 16,
                        ),

                        child: ListTile(

                          contentPadding:
                              const EdgeInsets.all(16),

                          leading: CircleAvatar(

                            child: Text(
                              usuario.nome
                                  .substring(0, 1)
                                  .toUpperCase(),
                            ),
                          ),

                          title: Text(

                            usuario.nome,

                            style: const TextStyle(
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          subtitle:
                              Text(usuario.email),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}