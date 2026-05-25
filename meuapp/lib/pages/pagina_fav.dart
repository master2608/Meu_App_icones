import 'package:flutter/material.dart';


class PaginaFav extends StatelessWidget {
  const PaginaFav({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favoritos'),
        backgroundColor: Colors.red,
      ),
      body: const Center(
        child: Text(
          'Bem-vindo à Página de Favoritos!',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}