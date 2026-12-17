import 'package:flutter/material.dart';

/// Pessoa B
///
/// Já vem pronto: campos, Form, GlobalKey, controllers e botão Salvar.
/// Falta (procure por TODO, na ordem dos números): validação e chamadas à API.
class ChamadoFormPage extends StatefulWidget {
  /// null = novo chamado; com valor = edição.
  final int? chamadoId;

  const ChamadoFormPage({super.key, this.chamadoId});

  @override
  State<ChamadoFormPage> createState() => _ChamadoFormPageState();
}

class _ChamadoFormPageState extends State<ChamadoFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _tituloController = TextEditingController();
  final _descricaoController = TextEditingController();

  int? _tecnicoId;
  String _status = 'aberto';

  // TODO (B2): preencher com os técnicos de GET /tecnicos.
  final List<DropdownMenuItem<int>> _tecnicos = [];

  @override
  void initState() {
    super.initState();
    // TODO (B2): carregar os técnicos (GET /tecnicos).
    // TODO (B3): se for edição, carregar o chamado (GET /chamados/{id})
    //   e preencher os campos.
    // Atualize a lista de técnicos e o _tecnicoId no mesmo setState:
    // um valor selecionado que não está na lista gera erro.
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _descricaoController.dispose();
    super.dispose();
  }

  // Cada validador devolve a mensagem de erro, ou null se o valor for válido.
  String? _validarTitulo(String? valor) {
    return null; // TODO (B1): título obrigatório.
  }

  String? _validarDescricao(String? valor) {
    return null; // TODO (B1): descrição obrigatória.
  }

  String? _validarTecnico(int? valor) {
    return null; // TODO (B1): técnico selecionado.
  }

  Future<void> _salvar() async {
    // TODO (B1): não enviar se o formulário for inválido.
    // TODO (B4): POST /chamados para criar ou PUT /chamados/{id} para editar.
    //   O PUT preserva o criadoEm.
    // TODO (B5): SnackBar de sucesso ou erro.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.chamadoId == null ? 'Novo chamado' : 'Editar chamado',
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _tituloController,
              decoration: const InputDecoration(labelText: 'Título'),
              validator: _validarTitulo,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descricaoController,
              decoration: const InputDecoration(labelText: 'Descrição'),
              maxLines: 4,
              validator: _validarDescricao,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<int>(
              key: ValueKey('tecnico-$_tecnicoId'),
              initialValue: _tecnicoId,
              decoration: const InputDecoration(labelText: 'Técnico'),
              items: _tecnicos,
              onChanged: (valor) => _tecnicoId = valor,
              validator: _validarTecnico,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              key: ValueKey('status-$_status'),
              initialValue: _status,
              decoration: const InputDecoration(labelText: 'Status'),
              items: const [
                DropdownMenuItem(value: 'aberto', child: Text('Aberto')),
                DropdownMenuItem(
                  value: 'em_andamento',
                  child: Text('Em andamento'),
                ),
                DropdownMenuItem(value: 'resolvido', child: Text('Resolvido')),
              ],
              onChanged: (valor) => _status = valor!,
            ),
            const SizedBox(height: 24),
            FilledButton(onPressed: _salvar, child: const Text('Salvar')),
          ],
        ),
      ),
    );
  }
}
