import 'package:flutter/material.dart';
import 'tarefa.dart';
import 'login_screen.dart';
import 'tarefa_card.dart';

class CalendarioScreen extends StatefulWidget {
  const CalendarioScreen({super.key});

  @override
  State<CalendarioScreen> createState() => _CalendarioScreenState();
}

class _CalendarioScreenState extends State<CalendarioScreen> {
  DateTime _mesExibido = DateTime(DateTime.now().year, DateTime.now().month);
  DateTime _diaSelecionado = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
  final List<Tarefa> _tarefas = [];
  int _proximoId = 1;

  static const _meses = [
    'Janeiro', 'Fevereiro', 'Março', 'Abril', 'Maio', 'Junho',
    'Julho', 'Agosto', 'Setembro', 'Outubro', 'Novembro', 'Dezembro'
  ];
  static const _diasSemana = ['SEG', 'TER', 'QUA', 'QUI', 'SEX', 'SÁB', 'DOM'];

  bool _mesmaData(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  List<Tarefa> get _tarefasDoDia {
    final lista = _tarefas.where((t) => _mesmaData(t.data, _diaSelecionado)).toList();
    lista.sort((a, b) {
      if (a.concluida != b.concluida) return a.concluida ? 1 : -1;
      return a.titulo.toLowerCase().compareTo(b.titulo.toLowerCase());
    });
    return lista;
  }

  void _mudarMes(int quantidade) {
    setState(() {
      _mesExibido = DateTime(_mesExibido.year, _mesExibido.month + quantidade);
      _diaSelecionado = DateTime(_mesExibido.year, _mesExibido.month, 1);
    });
  }

  void _adicionarTarefa() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Nova tarefa'),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(
            hintText: 'Ex.: Estudar Flutter',
            labelText: 'Nome da tarefa',
          ),
          onSubmitted: (_) => _salvarTarefa(controller.text, dialogContext),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => _salvarTarefa(controller.text, dialogContext),
            child: const Text('Adicionar'),
          ),
        ],
      ),
    );
  }

  void _salvarTarefa(String texto, BuildContext dialogContext) {
    final titulo = texto.trim();
    if (titulo.isEmpty) return;
    setState(() {
      _tarefas.add(Tarefa(
        id: _proximoId++,
        titulo: titulo,
        data: _diaSelecionado,
      ));
    });
    Navigator.pop(dialogContext);
  }

  void _alternarConclusao(Tarefa tarefa, bool? valor) {
    setState(() => tarefa.concluida = valor ?? false);
  }

  void _removerTarefa(Tarefa tarefa) {
    setState(() => _tarefas.removeWhere((item) => item.id == tarefa.id));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Tarefa removida.'), duration: Duration(seconds: 2)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final diasNoMes = DateTime(_mesExibido.year, _mesExibido.month + 1, 0).day;
    final primeiroDia = DateTime(_mesExibido.year, _mesExibido.month, 1);
    final deslocamento = primeiroDia.weekday - 1;
    final totalCelulas = ((deslocamento + diasNoMes) / 7).ceil() * 7;
    final concluidas = _tarefasDoDia.where((t) => t.concluida).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu planejamento', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFF7F4FF),
        actions: [
          IconButton(
            tooltip: 'Sair',
            onPressed: () => Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const LoginScreen()),
              (route) => false,
            ),
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 4, 18, 24),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF7656E8), Color(0xFF9B7CF2)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Um dia de cada vez ✨', style: TextStyle(color: Colors.white70)),
                        SizedBox(height: 7),
                        Text('Seus planos,\nno seu ritmo.', style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  const Icon(Icons.event_note_rounded, color: Colors.white, size: 62),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                const Expanded(
                  child: Text('Calendário', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: Color(0xFF30264A))),
                ),
                IconButton(onPressed: () => _mudarMes(-1), icon: const Icon(Icons.chevron_left)),
                Text('${_meses[_mesExibido.month - 1]} ${_mesExibido.year}', style: const TextStyle(fontWeight: FontWeight.w700)),
                IconButton(onPressed: () => _mudarMes(1), icon: const Icon(Icons.chevron_right)),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.fromLTRB(10, 15, 10, 12),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
              child: Column(
                children: [
                  Row(
                    children: _diasSemana.map((dia) => Expanded(
                      child: Center(child: Text(dia, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black45))),
                    )).toList(),
                  ),
                  const SizedBox(height: 12),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: totalCelulas,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 7,
                      mainAxisSpacing: 7,
                      crossAxisSpacing: 4,
                    ),
                    itemBuilder: (context, index) {
                      final numero = index - deslocamento + 1;
                      if (numero < 1 || numero > diasNoMes) return const SizedBox();
                      final data = DateTime(_mesExibido.year, _mesExibido.month, numero);
                      final selecionado = _mesmaData(data, _diaSelecionado);
                      final temTarefa = _tarefas.any((t) => _mesmaData(t.data, data));
                      return InkWell(
                        borderRadius: BorderRadius.circular(13),
                        onTap: () => setState(() => _diaSelecionado = data),
                        child: Container(
                          decoration: BoxDecoration(
                            color: selecionado ? const Color(0xFF7656E8) : Colors.transparent,
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('$numero', style: TextStyle(
                                fontWeight: selecionado ? FontWeight.bold : FontWeight.w500,
                                color: selecionado ? Colors.white : const Color(0xFF30264A),
                              )),
                              const SizedBox(height: 3),
                              Container(
                                width: 5, height: 5,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: temTarefa ? (selecionado ? Colors.white : const Color(0xFFFF9B62)) : Colors.transparent,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Lista do dia', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: Color(0xFF30264A))),
                      Text('${_diaSelecionado.day.toString().padLeft(2, '0')}/${_diaSelecionado.month.toString().padLeft(2, '0')}/${_diaSelecionado.year} • ${_tarefasDoDia.length} tarefas',
                        style: const TextStyle(color: Colors.black54, fontSize: 12)),
                    ],
                  ),
                ),
                FilledButton.icon(
                  onPressed: _adicionarTarefa,
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Adicionar'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFFF9B62),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (_tarefasDoDia.isEmpty)
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                child: const Column(
                  children: [
                    Icon(Icons.spa_outlined, size: 38, color: Color(0xFF9B85DC)),
                    SizedBox(height: 8),
                    Text('Tudo começa com um plano!', style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 4),
                    Text('Adicione uma tarefa para este dia.', style: TextStyle(color: Colors.black54, fontSize: 12)),
                  ],
                ),
              )
            else ...[
              if (_tarefasDoDia.any((t) => !t.concluida))
                _secaoTitulo('PENDENTES', _tarefasDoDia.where((t) => !t.concluida).length, const Color(0xFFFF9B62)),
              ..._tarefasDoDia.where((t) => !t.concluida).map((t) => TarefaCard(
                tarefa: t,
                onChanged: (v) => _alternarConclusao(t, v),
                onDelete: () => _removerTarefa(t),
              )),
              if (_tarefasDoDia.any((t) => t.concluida)) ...[
                const SizedBox(height: 10),
                _secaoTitulo('CONCLUÍDAS', concluidas, const Color(0xFF56B99A)),
                ..._tarefasDoDia.where((t) => t.concluida).map((t) => TarefaCard(
                  tarefa: t,
                  onChanged: (v) => _alternarConclusao(t, v),
                  onDelete: () => _removerTarefa(t),
                )),
              ],
            ],
            const SizedBox(height: 14),
            const Text(
              'As tarefas são mantidas durante a utilização desta demonstração. Ao fechar o aplicativo, a lista é reiniciada.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 10, color: Colors.black45),
            ),
          ],
        ),
      ),
    );
  }

  Widget _secaoTitulo(String titulo, int quantidade, Color cor) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 7),
      child: Row(
        children: [
          Container(width: 8, height: 8, decoration: BoxDecoration(color: cor, shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Text(titulo, style: TextStyle(fontSize: 11, letterSpacing: 1.1, fontWeight: FontWeight.bold, color: cor)),
          const SizedBox(width: 6),
          Text('($quantidade)', style: const TextStyle(fontSize: 11, color: Colors.black45)),
        ],
      ),
    );
  }
}
