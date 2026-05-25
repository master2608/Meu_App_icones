import 'package:flutter/material.dart';


class PaginaPerfil extends StatelessWidget {
  const PaginaPerfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil'),
        backgroundColor: Colors.grey,
      ),
      body: const Center(
        child: Text(
          'Bem-vindo à Página de Perfil!',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
