import 'package:flutter/material.dart';

import '../models/tarefa.dart';
import '../services/api_service.dart';

import 'cadastro_tarefa_screen.dart';
import 'tarefas_screen.dart';
import 'usuarios_screen.dart';
import 'cadastro_usuario_screen.dart';
import 'login_screen.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final api = ApiService();

  List<Tarefa> tarefas = [];

  int pendentes = 0;
  int andamento = 0;
  int concluidas = 0;
  int usuarios = 0;

  int paginaAtual = 0;

  @override
  void initState() {
    super.initState();

    carregarDashboard();
  }

  Future<void> carregarDashboard() async {
    try {
      final lista = await api.getList('/tarefas');

      final listaUsuarios = await api.getList('/usuarios');

      usuarios = listaUsuarios.length;

      tarefas = lista.map((e) => Tarefa.fromJson(e)).toList();

      pendentes = tarefas
          .where(
            (t) => t.status == 'PENDENTE',
          )
          .length;

      andamento = tarefas
          .where(
            (t) => t.status == 'EM_ANDAMENTO',
          )
          .length;

      concluidas = tarefas
          .where(
            (t) => t.status == 'CONCLUIDA',
          )
          .length;

      setState(() {});
    } catch (e) {
      debugPrint(
        'Erro dashboard: $e',
      );
    }
  }

  void abrir(BuildContext context, Widget tela) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => tela,
      ),
    ).then((_) {
      carregarDashboard();
    });
  }

  Widget resumoCard(
    String titulo,
    String valor,
    IconData icone,
    Color cor,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(15),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icone,
            color: cor,
            size: 30,
          ),
          const SizedBox(height: 18),
          Text(
            valor,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            titulo,
            style: TextStyle(
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }

  Widget tarefaCard({
    required String titulo,
    required String status,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          backgroundColor: status == 'CONCLUIDA'
              ? Colors.green.withAlpha(30)
              : status == 'EM_ANDAMENTO'
                  ? Colors.orange.withAlpha(30)
                  : Colors.blue.withAlpha(30),
          child: Icon(
            status == 'CONCLUIDA'
                ? Icons.check
                : status == 'EM_ANDAMENTO'
                    ? Icons.timelapse
                    : Icons.pending,
            color: status == 'CONCLUIDA'
                ? Colors.green
                : status == 'EM_ANDAMENTO'
                    ? Colors.orange
                    : Colors.blue,
          ),
        ),
        title: Text(
          titulo,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(status),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 18,
        ),
        onTap: () {},
      ),
    );
  }

  Widget telaInicio() {
    return RefreshIndicator(
      onRefresh: carregarDashboard,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 10),
          const Text(
            'Olá Admin 👋',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Gerencie suas tarefas compartilhadas.',
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 28),
          Row(
            children: [
              Expanded(
                child: resumoCard(
                  'Pendentes',
                  '$pendentes',
                  Icons.pending_actions,
                  Colors.orange,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: resumoCard(
                  'Concluídas',
                  '$concluidas',
                  Icons.check_circle,
                  Colors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: resumoCard(
                  'Em andamento',
                  '$andamento',
                  Icons.timelapse,
                  Colors.blue,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: resumoCard(
                  'Usuários',
                  '$usuarios',
                  Icons.people,
                  Colors.purple,
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          const Text(
            'Tarefas Recentes',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 18),
          ...tarefas.take(3).map(
                (tarefa) => tarefaCard(
                  titulo: tarefa.titulo,
                  status: tarefa.status,
                ),
              ),
        ],
      ),
    );
  }

  Widget telaPerfil() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 50,
            backgroundColor:
                Theme.of(context).colorScheme.primary.withAlpha(40),
            child: Icon(
              Icons.person,
              size: 50,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Administrador',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'admin@email.com',
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 16,
            ),
          ),
          FilledButton.icon(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => const LoginScreen(),
                ),
              );
            },
            icon: const Icon(Icons.logout),
            label: const Text('Sair'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final telas = [
      telaInicio(),
      const TarefasScreen(),
      const UsuariosScreen(),
      telaPerfil(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('TaskShare'),
      ),
      body: telas[paginaAtual],
      floatingActionButton: paginaAtual == 1
          ? FloatingActionButton(
              heroTag: 'fab_tarefa',
              onPressed: () {
                abrir(
                  context,
                  const CadastroTarefaScreen(),
                );
              },
              child: const Icon(Icons.add),
            )
          : paginaAtual == 2
              ? FloatingActionButton(
                  heroTag: 'fab_usuario',
                  onPressed: () {
                    abrir(
                      context,
                      const CadastroUsuarioScreen(),
                    );
                  },
                  child: const Icon(
                    Icons.person_add,
                  ),
                )
              : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: paginaAtual,
        onDestinationSelected: (index) {
          setState(() {
            paginaAtual = index;
          });

          carregarDashboard();
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Início',
          ),
          NavigationDestination(
            icon: Icon(Icons.task_outlined),
            selectedIcon: Icon(Icons.task),
            label: 'Tarefas',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline),
            selectedIcon: Icon(Icons.people),
            label: 'Usuários',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}
