class Tarefa {
  Tarefa({
    required this.id,
    required this.titulo,
    required this.data,
    this.concluida = false,
  });

  final int id;
  String titulo;
  DateTime data;
  bool concluida;
}
