import 'package:flutter/material.dart';

/// Pessoa C
///
/// Já vem pronto: layout do detalhe, lista e campo de comentário.
/// Falta (procure por TODO, na ordem dos números): API, estados de tela,
/// validação e confirmação.
class ChamadoDetalhePage extends StatefulWidget {
  final int chamadoId;

  const ChamadoDetalhePage({super.key, required this.chamadoId});

  @override
  State<ChamadoDetalhePage> createState() => _ChamadoDetalhePageState();
}

class _ChamadoDetalhePageState extends State<ChamadoDetalhePage> {
  final _formKey = GlobalKey<FormState>();
  final _comentarioController = TextEditingController();

  // TODO (C2): preencher com GET /chamados/{id}/comentarios.
  // Pode trocar o Map pelo modelo Comentario criado pelo trio.
  final List<Map<String, dynamic>> _comentarios = [];

  @override
  void initState() {
    super.initState();
    // TODO (C1): carregar o chamado com GET /chamados/{id}?_expand=tecnico.
    // TODO (C2): carregar os comentários.
    // TODO (C5): mostrar os estados de carregando, erro e sem comentários.
  }

  @override
  void dispose() {
    _comentarioController.dispose();
    super.dispose();
  }

  String? _validarComentario(String? valor) {
    return null; // TODO (C3): não aceitar texto vazio.
  }

  Future<void> _enviar() async {
    // TODO (C3): validar, fazer POST /comentarios e atualizar a lista.
  }

  Future<void> _excluir(int comentarioId) async {
    // TODO (C4): pedir confirmação, fazer DELETE /comentarios/{id}
    //   e atualizar a lista.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Chamado #${widget.chamadoId}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // TODO (C1): trocar os textos abaixo pelos dados do chamado,
          //   com o NOME do técnico.
          const Card(
            child: ListTile(
              title: Text('Título do chamado'),
              subtitle: Text('Descrição\nStatus: -\nTécnico: -'),
              isThreeLine: true,
            ),
          ),
          const SizedBox(height: 16),
          Text('Comentários', style: Theme.of(context).textTheme.titleMedium),
          for (final comentario in _comentarios)
            ListTile(
              title: Text('${comentario['texto']}'),
              trailing: IconButton(
                tooltip: 'Excluir',
                icon: const Icon(Icons.delete),
                onPressed: () => _excluir(comentario['id'] as int),
              ),
            ),
          const SizedBox(height: 16),
          Form(
            key: _formKey,
            child: TextFormField(
              controller: _comentarioController,
              decoration: const InputDecoration(labelText: 'Novo comentário'),
              validator: _validarComentario,
            ),
          ),
          const SizedBox(height: 8),
          FilledButton(onPressed: _enviar, child: const Text('Comentar')),
        ],
      ),
    );
  }
}
