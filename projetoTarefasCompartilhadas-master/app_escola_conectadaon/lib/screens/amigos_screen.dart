import 'package:flutter/material.dart';

class AmigosScreen extends StatelessWidget {
  const AmigosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meus Amigos'),
      ),
      body: const Center(
        child: Text(
          'Tela de Amigos',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
