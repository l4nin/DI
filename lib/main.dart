import 'package:flutter/material.dart';
import 'data/game_data.dart';
import 'models/game.dart';
import 'screens/auth_screens.dart';
import 'screens/home_shell.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const GameZoneApp());
}

/// Punto de entrada de GameZone: configura el tema y conserva los datos
/// principales mientras el usuario navega por la aplicación.
class GameZoneApp extends StatefulWidget {
  const GameZoneApp({super.key});

  @override
  State<GameZoneApp> createState() => _GameZoneAppState();
}

class _GameZoneAppState extends State<GameZoneApp> {
  /// Permite navegar desde callbacks compartidos sin depender de un BuildContext externo.
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  /// Lista compartida de videojuegos; las pantallas pueden modificarla.
  final List<Game> _games = initialGames.map((game) => Game(
    id: game.id,
    name: game.name,
    genre: game.genre,
    platform: game.platform,
    rating: game.rating,
    image: game.image,
    status: game.status,
    hours: game.hours,
  )).toList();

  void _openHome() {
    _navigatorKey.currentState!.pushReplacement(
      MaterialPageRoute(builder: (_) => HomeShell(games: _games)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: _navigatorKey,
      title: 'GameZone',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: WelcomeScreen(onContinue: _openHome),
    );
  }
}
