import 'package:flutter/material.dart';
import 'chamado_detalhe_page.dart';
import 'chamado_form_page.dart';

/// Pessoa A
///
/// Já vem pronto: botão de novo chamado e navegação para as outras telas.
/// Falta (procure por TODO, na ordem dos números): API, lista e filtro.
class ChamadosPage extends StatelessWidget {
  const ChamadosPage({super.key});

  void _abrir(BuildContext context, Widget pagina) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => pagina));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chamados')),
      // TODO (A1): criar lib/services/lista_service.dart com
      //   GET /chamados?_expand=tecnico (usando Dio).
      // TODO (A2): trocar a lista abaixo por um FutureBuilder, com os estados
      //   de carregando, erro e lista vazia.
      // TODO (A3): em cada item, mostrar título, status e o NOME do técnico.
      // TODO (A4): filtrar por status com query parameter (?status=...).
      // TODO (A5): botão de atualizar; tocar no item abre o detalhe;
      //   botão de editar em cada item.
      // TODO (A6): remover os itens temporários abaixo. Eles existem para
      //   B e C testarem suas telas enquanto a lista não fica pronta.
      body: ListView(
        children: [
          ListTile(
            title: const Text('Abrir detalhe do chamado 1'),
            onTap: () => _abrir(context, const ChamadoDetalhePage(chamadoId: 1)),
          ),
          ListTile(
            title: const Text('Editar chamado 1'),
            onTap: () => _abrir(context, const ChamadoFormPage(chamadoId: 1)),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _abrir(context, const ChamadoFormPage()),
        child: const Icon(Icons.add),
      ),
    );
  }
}
