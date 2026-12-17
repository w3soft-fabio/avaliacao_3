class Comentario {
  final int? id;
  final int chamadoId;
  final String texto;
  final String criadoEm;

  Comentario({
    this.id,
    required this.chamadoId,
    required this.texto,
    required this.criadoEm,
  });

  factory Comentario.fromMap(Map<String, dynamic> map) {
    return Comentario(
      id: map['id'] as int?,
      chamadoId: map['chamadoId'] as int? ?? 0,
      texto: map['texto'] as String? ?? '',
      criadoEm: map['criadoEm'] as String? ?? '',
    );
  }

  /// O id não é enviado no POST.
  Map<String, dynamic> toMap() {
    return {
      'chamadoId': chamadoId,
      'texto': texto,
      'criadoEm': criadoEm,
    };
  }
}
