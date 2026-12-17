class Tecnico {
  final int? id;
  final String nome;

  Tecnico({this.id, required this.nome});

  factory Tecnico.fromMap(Map<String, dynamic> map) {
    return Tecnico(
      id: map['id'] as int?,
      nome: map['nome'] as String? ?? '',
    );
  }
}
