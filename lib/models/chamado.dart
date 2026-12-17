import 'tecnico.dart';

class Chamado {
  final int? id;
  final String titulo;
  final String descricao;

  /// aberto, em_andamento ou resolvido
  final String status;
  final int tecnicoId;
  final String criadoEm;

  /// Só vem preenchido quando a requisição usa ?_expand=tecnico.
  final Tecnico? tecnico;

  Chamado({
    this.id,
    required this.titulo,
    required this.descricao,
    required this.status,
    required this.tecnicoId,
    required this.criadoEm,
    this.tecnico,
  });

  factory Chamado.fromMap(Map<String, dynamic> map) {
    return Chamado(
      id: map['id'] as int?,
      titulo: map['titulo'] as String? ?? '',
      descricao: map['descricao'] as String? ?? '',
      status: map['status'] as String? ?? 'aberto',
      tecnicoId: map['tecnicoId'] as int? ?? 0,
      criadoEm: map['criadoEm'] as String? ?? '',
      tecnico: map['tecnico'] is Map<String, dynamic>
          ? Tecnico.fromMap(map['tecnico'] as Map<String, dynamic>)
          : null,
    );
  }

  /// O id não é enviado: no POST o servidor gera, no PUT ele vai na URL.
  Map<String, dynamic> toMap() {
    return {
      'titulo': titulo,
      'descricao': descricao,
      'status': status,
      'tecnicoId': tecnicoId,
      'criadoEm': criadoEm,
    };
  }

  static String statusLegivel(String status) {
    switch (status) {
      case 'aberto':
        return 'Aberto';
      case 'em_andamento':
        return 'Em andamento';
      case 'resolvido':
        return 'Resolvido';
      default:
        return status;
    }
  }
}
