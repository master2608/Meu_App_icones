import 'package:flutter/material.dart';

class PaginaConfig extends StatelessWidget {
  const PaginaConfig({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configurações'),
      ),
      body: Center(
        // Quando o usuário clicar neste botão, o modal abre direto na tela
        child: ElevatedButton.icon(
          icon: const Icon(Icons.settings),
          label: const Text('Abrir Configurações'),
          onPressed: () {
            // Este comando abre o modal IMEDIATAMENTE sobre a tela atual
            showModalBottomSheet(
              context: context,
              isScrollControlled: true, // Permite ajustar o tamanho livremente
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              builder: (BuildContext context) {
                return Padding(
                  // Garante que o modal não fique por baixo do teclado se ele abrir
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    height: 280, // Altura do painel na tela
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Ajustes Rápidos',
                          style: TextStyle(
                            fontSize: 20, 
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text('Altere as preferências diretamente por aqui.'),
                        const Spacer(),
                        
                        // Botão interno para fechar o modal e voltar à tela de fundo
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => Navigator.pop(context), // Fecha o modal direto
                            child: const Text('Salvar e Fechar'),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
