import 'package:flutter/material.dart';
import 'pages/chamados_page.dart';

void main() {
  runApp(const ChamadosApp());
}

class ChamadosApp extends StatelessWidget {
  const ChamadosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chamados',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const ChamadosPage(),
    );
  }
}
