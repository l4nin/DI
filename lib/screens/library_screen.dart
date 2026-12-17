import 'package:flutter/material.dart';
import '../models/game.dart';
import '../theme/app_theme.dart';
import '../widgets/game_card.dart';

/// Biblioteca personal: permite crear, clasificar, editar y eliminar juegos.
class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key, required this.games, required this.onChanged});
  final List<Game> games;
  final ValueChanged<Game> onChanged;

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  String _filter = 'Todos';

  List<Game> get _filteredGames => widget.games.where((game) => _filter == 'Todos' || game.status.label == _filter).toList();

  @override
  Widget build(BuildContext context) {
    final playing = widget.games.where((game) => game.status == GameStatus.playing).length;
    final completed = widget.games.where((game) => game.status == GameStatus.completed).length;
    final totalHours = widget.games.fold<int>(0, (total, game) => total + game.hours);
    final games = _filteredGames;
    return ListView(padding: const EdgeInsets.fromLTRB(18, 18, 18, 24), children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Mi biblioteca', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
          SizedBox(height: 4), Text('Tus mundos, en un solo lugar.', style: TextStyle(color: AppColors.muted)),
        ]),
        IconButton.filled(onPressed: _showAddDialog, icon: const Icon(Icons.add), style: IconButton.styleFrom(backgroundColor: AppColors.primary)),
      ]),
      const SizedBox(height: 20),
      Container(padding: const EdgeInsets.symmetric(vertical: 17, horizontal: 8), decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(18)), child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
        _Stat(value: '${widget.games.length}', label: 'Juegos'),
        _Stat(value: '$totalHours', label: 'Horas jugadas'),
        _Stat(value: '$completed', label: 'Logros'),
      ])),
      const SizedBox(height: 17),
      DropdownButtonFormField<String>(value: _filter, decoration: const InputDecoration(labelText: 'Filtrar colección', prefixIcon: Icon(Icons.filter_list)), items: ['Todos', 'Pendiente', 'Jugando', 'Terminado'].map((value) => DropdownMenuItem(value: value, child: Text(value))).toList(), onChanged: (value) => setState(() => _filter = value ?? 'Todos')),
      const SizedBox(height: 20),
      const Text('Tu colección', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
      const SizedBox(height: 12),
      if (games.isEmpty) const Padding(padding: EdgeInsets.all(24), child: Text('No hay juegos en esta categoría.', textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted))),
      ListView.builder(
        itemCount: games.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final game = games[index];
          return GameCard(
            game: game,
            trailing: PopupMenuButton<String>(
              icon: const Icon(Icons.more_horiz, color: AppColors.muted),
              onSelected: (action) {
                if (action == 'status') _showStatusDialog(game);
                if (action == 'delete') _confirmDelete(game);
              },
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'status', child: Text('Cambiar estado')),
                PopupMenuItem(value: 'delete', child: Text('Eliminar de biblioteca')),
              ],
            ),
            onTap: () => _showStatusDialog(game),
          );
        },
      ),
      const SizedBox(height: 8),
      Text('Jugando: $playing  ·  Completados: $completed', style: const TextStyle(color: AppColors.muted, fontSize: 12)),
    ]);
  }

  /// Muestra un formulario sencillo para añadir un juego personalizado.
  Future<void> _showAddDialog() async {
    final nameController = TextEditingController();
    final genreController = TextEditingController();
    String platform = 'PC';
    final created = await showDialog<Game>(context: context, builder: (dialogContext) => StatefulBuilder(builder: (context, refreshDialog) => AlertDialog(
      backgroundColor: AppColors.surface,
      title: const Text('Añadir videojuego'),
      content: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: nameController, autofocus: true, decoration: const InputDecoration(labelText: 'Nombre del juego')),
        const SizedBox(height: 12),
        TextField(controller: genreController, decoration: const InputDecoration(labelText: 'Género')),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(value: platform, decoration: const InputDecoration(labelText: 'Plataforma'), items: ['PC', 'PS5', 'Xbox', 'Nintendo Switch'].map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(), onChanged: (value) => refreshDialog(() => platform = value ?? 'PC')),
      ])),
      actions: [
        TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancelar')),
        FilledButton(onPressed: () {
          final name = nameController.text.trim();
          final genre = genreController.text.trim();
          if (name.isEmpty || genre.isEmpty) return;
          Navigator.pop(dialogContext, Game(id: DateTime.now().microsecondsSinceEpoch, name: name, genre: genre, platform: platform, rating: 0, image: 'assets/images/eclipse.jpg'));
        }, child: const Text('Añadir')),
      ],
    )));
    nameController.dispose();
    genreController.dispose();
    if (created != null && mounted) {
      setState(() => widget.games.add(created));
      widget.onChanged(created);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${created.name} añadido a tu biblioteca.')));
    }
  }

  /// Permite cambiar el estado del juego y refresca los contadores.
  Future<void> _showStatusDialog(Game game) async {
    final status = await showDialog<GameStatus>(context: context, builder: (context) => SimpleDialog(
      backgroundColor: AppColors.surface,
      title: Text(game.name),
      children: GameStatus.values.map((value) => SimpleDialogOption(
        onPressed: () => Navigator.pop(context, value),
        child: Row(children: [if (game.status == value) const Icon(Icons.check, color: AppColors.primaryLight, size: 18), const SizedBox(width: 8), Text(value.label)]),
      )).toList(),
    ));
    if (status != null && mounted) {
      setState(() => game.status = status);
      widget.onChanged(game);
    }
  }

  /// Solicita confirmación antes de eliminar definitivamente el elemento local.
  Future<void> _confirmDelete(Game game) async {
    final confirm = await showDialog<bool>(context: context, builder: (context) => AlertDialog(
      backgroundColor: AppColors.surface,
      title: const Text('Eliminar videojuego'),
      content: Text('¿Quieres eliminar ${game.name} de tu biblioteca?'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
        FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Eliminar')),
      ],
    ));
    if (confirm == true && mounted) {
      setState(() => widget.games.removeWhere((item) => item.id == game.id));
      widget.onChanged(game);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${game.name} eliminado.')));
    }
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});
  final String value; final String label;
  @override
  Widget build(BuildContext context) => Column(children: [
    Text(value, style: const TextStyle(color: AppColors.primaryLight, fontSize: 22, fontWeight: FontWeight.w900)),
    Text(label, style: const TextStyle(color: AppColors.muted, fontSize: 10)),
  ]);
}
