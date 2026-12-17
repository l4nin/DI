import 'package:flutter/material.dart';
import '../data/game_data.dart';
import '../models/game.dart';
import '../theme/app_theme.dart';
import '../widgets/bottom_navigation.dart';
import 'library_screen.dart';
import 'search_screen.dart';

/// Contenedor de las tres secciones principales y propietario del estado local.
/// La lista se comparte entre Inicio, Buscar y Biblioteca para reflejar cambios.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.games});
  final List<Game> games;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;

  void _addGame(Game game) {
    setState(() {
      if (!widget.games.any((item) => item.name.toLowerCase() == game.name.toLowerCase())) {
        widget.games.add(game);
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${game.name} añadido a tu biblioteca.')));
  }

  void _changeGame(Game game) => setState(() {});

  @override
  Widget build(BuildContext context) {
    final pages = [
      _HomeScreen(games: widget.games, onAdd: _addGame, onSearch: () => setState(() => _selectedIndex = 1)),
      SearchScreen(games: widget.games, onAdd: _addGame),
      LibraryScreen(games: widget.games, onChanged: _changeGame),
    ];
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: _selectedIndex, children: pages)),
      bottomNavigationBar: GameZoneNavigation(currentIndex: _selectedIndex, onTap: (index) => setState(() => _selectedIndex = index)),
    );
  }
}

/// Inicio: saludo, buscador, videojuego destacado y recomendaciones.
class _HomeScreen extends StatelessWidget {
  const _HomeScreen({required this.games, required this.onAdd, required this.onSearch});
  final List<Game> games; final ValueChanged<Game> onAdd; final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) {
    final featured = games.firstWhere((game) => game.name == 'Eclipse', orElse: () => initialGames.first);
    final recommendations = games.where((game) => game.name != featured.name).take(3).toList();
    return ListView(padding: const EdgeInsets.fromLTRB(18, 14, 18, 24), children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('¡Hola, gamer!', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
          SizedBox(height: 3), Text('Un nuevo mundo empieza aquí.', style: TextStyle(color: AppColors.muted)),
        ]),
        const CircleAvatar(backgroundColor: AppColors.primary, child: Text('GZ', style: TextStyle(fontWeight: FontWeight.bold))),
      ]),
      const SizedBox(height: 20),
      GestureDetector(onTap: onSearch, child: const AbsorbPointer(child: TextField(decoration: InputDecoration(hintText: 'Buscar videojuegos...', prefixIcon: Icon(Icons.search), suffixIcon: Icon(Icons.tune))))),
      const SizedBox(height: 22),
      const _SectionTitle(title: 'SELECCIÓN GAMEZONE', trailing: 'DESTACADO'),
      const SizedBox(height: 10),
      _FeaturedGame(game: featured, onAdd: () => onAdd(featured)),
      const SizedBox(height: 26),
      const _SectionTitle(title: 'Para tu próxima partida', trailing: 'RECOMENDADOS'),
      const SizedBox(height: 12),
      ...recommendations.map((game) => _RecommendationTile(game: game, onAdd: () => onAdd(game))),
      const SizedBox(height: 10),
      const Text('Explora, descubre y guarda tus próximos videojuegos favoritos.', style: TextStyle(color: AppColors.muted, fontSize: 12)),
    ]);
  }
}

class _FeaturedGame extends StatelessWidget {
  const _FeaturedGame({required this.game, required this.onAdd});
  final Game game; final VoidCallback onAdd;
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(22),
    child: Stack(children: [
      Image.asset(game.image, height: 230, width: double.infinity, fit: BoxFit.cover),
      Container(height: 230, decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Color(0xE6090A11)]))),
      Positioned(left: 17, right: 17, bottom: 17, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('AVENTURA · CIENCIA FICCIÓN', style: TextStyle(color: AppColors.accent, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
        Text(game.name, style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w900)),
        const Text('El universo no termina donde crees.', style: TextStyle(color: Colors.white70, fontSize: 12)),
        const SizedBox(height: 10),
        Row(children: [
          FilledButton(onPressed: onAdd, style: FilledButton.styleFrom(backgroundColor: AppColors.primary), child: const Text('Añadir a biblioteca')),
          const Spacer(), const Icon(Icons.star, color: AppColors.accent, size: 16), const SizedBox(width: 4), Text(game.rating.toStringAsFixed(1)),
        ]),
      ])),
    ]),
  );
}

class _RecommendationTile extends StatelessWidget {
  const _RecommendationTile({required this.game, required this.onAdd});
  final Game game; final VoidCallback onAdd;
  @override
  Widget build(BuildContext context) => Card(
    color: AppColors.surface, margin: const EdgeInsets.only(bottom: 10),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)),
    child: Row(children: [
      ClipRRect(borderRadius: const BorderRadius.horizontal(left: Radius.circular(17)), child: Image.asset(game.image, width: 112, height: 100, fit: BoxFit.cover)),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(game.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        Text('${game.genre} · ${game.platform}', style: const TextStyle(color: AppColors.muted, fontSize: 11)),
        const SizedBox(height: 6), Row(children: [const Icon(Icons.star, size: 14, color: AppColors.accent), Text(' ${game.rating}')]),
      ])),
      IconButton(onPressed: onAdd, icon: const Icon(Icons.add_circle_outline, color: AppColors.primaryLight)),
    ]),
  );
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.trailing});
  final String title; final String trailing;
  @override
  Widget build(BuildContext context) => Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
    Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
    Text(trailing, style: const TextStyle(color: AppColors.primaryLight, fontSize: 9, letterSpacing: 1, fontWeight: FontWeight.bold)),
  ]);
}
