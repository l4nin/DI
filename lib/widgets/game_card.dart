import 'package:flutter/material.dart';
import '../models/game.dart';
import '../theme/app_theme.dart';

/// Tarjeta reutilizable que presenta la imagen y los datos de un videojuego.
class GameCard extends StatelessWidget {
  const GameCard({super.key, required this.game, this.trailing, this.onTap});

  final Game game;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.surface,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(game.image, width: 82, height: 72, fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(game.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('${game.genre} · ${game.platform}', style: const TextStyle(color: AppColors.muted, fontSize: 12)),
              const SizedBox(height: 5),
              Row(children: [
                const Icon(Icons.star, color: AppColors.accent, size: 14),
                const SizedBox(width: 4),
                Text(game.rating.toStringAsFixed(1), style: const TextStyle(fontSize: 12)),
                const SizedBox(width: 10),
                Text(game.status.label, style: const TextStyle(color: AppColors.primaryLight, fontSize: 11)),
              ]),
            ])),
            if (trailing != null) trailing!,
          ]),
        ),
      ),
    );
  }
}
