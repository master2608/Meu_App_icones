import 'package:flutter/material.dart';
import '../widgets/card_icones.dart';
import 'pagina_perfil.dart';
import 'pagina_config.dart';
import 'pagina_fav.dart';
import 'pagina_not.dart';


class TelaHome extends StatefulWidget {
  const TelaHome({super.key});

  @override
  State<TelaHome> createState() => _TelaHomeState();
}

class _TelaHomeState extends State<TelaHome> {
  // Estado que armazena a mensagem dinâmica
  String _mensagem = "Nenhum botão clicado ainda.";

  // Função para atualizar a mensagem usando setState
  void _atualizarMensagem(String novaMensagem) {
    setState(() {
      _mensagem = novaMensagem;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu App de Ícones'),
      ),
      body: Column(
        children: [
          
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16.0),
            color: Colors.indigo.withOpacity(0.1),
            child: Text(
              _mensagem,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.w600,
                color: Colors.indigo,
              ),
            ),
          ),
          
          
          Expanded(
            child: ListView(
              children: [
                CardIcone(
                  icone: Icons.person,
                  titulo: 'Perfil',
                  descricao: 'Gerencie suas informações de conta e foto.',
                  textoBotao: 'Acessar Perfil',
                  cor: const Color.fromARGB(255, 128, 128, 128),

                  
                  aoClicar: () {
                    _atualizarMensagem('Você clicou em Perfil'); 

                    Navigator.push( context, MaterialPageRoute(builder: (context) => const PaginaPerfil()), 
                    );
                   },
                  ),
                  CardIcone(
                  icone: Icons.settings,
                  titulo: 'Configurações',
                  descricao: 'Ajuste notificações, privacidade e segurança.',
                  textoBotao: 'Abrir Ajustes',
                  cor: Colors.orange,
                  aoClicar: () {
                    _atualizarMensagem('Você clicou em Perfil'); 

                    Navigator.push(context, MaterialPageRoute(builder: (context) => const PaginaConfig()), 
                    );
                   },
                ),
                CardIcone(
                  icone: Icons.favorite,
                  titulo: 'Favoritos',
                  descricao: 'Visualize seus itens favoritados.',
                  textoBotao: 'Ver Favoritos',
                  cor: Colors.red,
                  aoClicar: () {
                    _atualizarMensagem('Você clicou em Perfil'); 

                    Navigator.push(context, MaterialPageRoute(builder: (context) => const PaginaFav()),
                    );
                   },
                ),
                CardIcone(
                  icone: Icons.notifications,
                  titulo: 'Notificações',
                  descricao: 'Confira seus alertas e mensagens recentes.',
                  textoBotao: 'Ver Alertas',
                  cor: Colors.green,
                  aoClicar: () {
                    _atualizarMensagem('Você clicou em Perfil'); 

                    Navigator.push( context, MaterialPageRoute(builder: (context) => const PaginaNotifi()), 
                    );
                   },
                ),
              ],
            ),
          ),
          
          
          const Padding(
            padding: EdgeInsets.all(12.0),
            child: Text(
              'Desenvolvido por: Arthur Master',
              style: TextStyle(
                fontSize: 12.0,
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _atualizarMensagem('Você clicou no Botão Flutuante!'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
