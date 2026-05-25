import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'pages/tela_home.dart';

void main() {
  runApp(DevicePreview(
    builder: (context) => MeuAppDeIcones(),
  ));
}

class MeuAppDeIcones extends StatelessWidget {
  const MeuAppDeIcones({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meu App de Ícones',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.indigo,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const TelaHome(),
    );
  }
}
