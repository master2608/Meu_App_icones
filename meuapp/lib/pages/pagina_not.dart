import 'package:flutter/material.dart';


class PaginaNotifi extends StatelessWidget {
  const PaginaNotifi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notificações'),
        backgroundColor: Colors.green,
      ),
      body: const Center(
        child: Text(
          'Bem-vindo à Página de Notificações!',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}