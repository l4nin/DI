import 'package:flutter/material.dart';
import '../data/game_data.dart';
import '../models/game.dart';
import '../theme/app_theme.dart';
import '../widgets/game_card.dart';

/// Buscador de videojuegos con filtro por texto y género.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, required this.games, required this.onAdd});
  final List<Game> games;
  final ValueChanged<Game> onAdd;
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  String _genre = 'Todos';

  @override
  void dispose() { _searchController.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final catalog = [...initialGames, ...widget.games].fold<Map<String, Game>>({}, (map, game) { map[game.name] = game; return map; }).values.toList();
    final query = _searchController.text.toLowerCase();
    final results = catalog.where((game) => game.name.toLowerCase().contains(query) && (_genre == 'Todos' || game.genre == _genre)).toList();
    return ListView(padding: const EdgeInsets.fromLTRB(18, 18, 18, 24), children: [
      const Text('Buscar juegos', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
      const SizedBox(height: 6), const Text('Encuentra tu próxima aventura.', style: TextStyle(color: AppColors.muted)),
      const SizedBox(height: 18),
      TextField(controller: _searchController, onChanged: (_) => setState(() {}), decoration: InputDecoration(hintText: 'Buscar videojuegos...', prefixIcon: const Icon(Icons.search), suffixIcon: IconButton(onPressed: () { _searchController.clear(); setState(() {}); }, icon: const Icon(Icons.close)))),
      const SizedBox(height: 16),
      DropdownButtonFormField<String>(value: _genre, decoration: const InputDecoration(labelText: 'Filtrar por género', prefixIcon: Icon(Icons.tune)), items: ['Todos', 'Aventura', 'RPG', 'Carreras', 'Acción'].map((genre) => DropdownMenuItem(value: genre, child: Text(genre))).toList(), onChanged: (value) => setState(() => _genre = value ?? 'Todos')),
      const SizedBox(height: 24),
      Text(query.isEmpty ? 'Tendencias ahora' : 'Resultados (${results.length})', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
      const SizedBox(height: 12),
      if (results.isEmpty) const Padding(padding: EdgeInsets.all(24), child: Text('No se han encontrado videojuegos.', textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted))),
      ...results.map((game) => GameCard(game: game, trailing: IconButton(tooltip: 'Añadir a biblioteca', onPressed: () => widget.onAdd(game), icon: const Icon(Icons.add_circle_outline, color: AppColors.primaryLight)))),
    ]);
  }
}
