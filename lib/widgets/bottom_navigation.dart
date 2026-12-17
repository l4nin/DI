import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Barra inferior compartida por las secciones principales de jugadores.
class GameZoneNavigation extends StatelessWidget {
  const GameZoneNavigation({super.key, required this.currentIndex, required this.onTap});

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      backgroundColor: AppColors.surface,
      indicatorColor: AppColors.primary.withOpacity(0.22),
      selectedIndex: currentIndex,
      onDestinationSelected: onTap,
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Inicio'),
        NavigationDestination(icon: Icon(Icons.search), label: 'Buscar'),
        NavigationDestination(icon: Icon(Icons.video_library_outlined), selectedIcon: Icon(Icons.video_library), label: 'Biblioteca'),
      ],
    );
  }
}
