import 'package:flutter/material.dart';
import 'tarefa.dart';

class TarefaCard extends StatelessWidget {
  const TarefaCard({
    super.key,
    required this.tarefa,
    required this.onChanged,
    required this.onDelete,
  });

  final Tarefa tarefa;
  final ValueChanged<bool?> onChanged;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: tarefa.concluida ? const Color(0xFFE3F3ED) : const Color(0xFFECE6FF)),
      ),
      child: Row(
        children: [
          Checkbox(
            value: tarefa.concluida,
            activeColor: const Color(0xFF56B99A),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
            onChanged: onChanged,
          ),
          Expanded(
            child: Text(
              tarefa.titulo,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: tarefa.concluida ? Colors.black45 : const Color(0xFF30264A),
                decoration: tarefa.concluida ? TextDecoration.lineThrough : TextDecoration.none,
              ),
            ),
          ),
          IconButton(
            tooltip: 'Excluir tarefa',
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline_rounded, color: Color(0xFFE17B78)),
          ),
        ],
      ),
    );
  }
}
