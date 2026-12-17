import '../models/game.dart';

/// Datos locales de demostración para que la aplicación funcione sin servidor.
final List<Game> initialGames = [
  Game(id: 1, name: 'Eclipse', genre: 'Aventura', platform: 'PC', rating: 4.9,
      image: 'assets/images/eclipse.jpg', status: GameStatus.playing, hours: 32),
  Game(id: 2, name: 'Elyndra', genre: 'RPG', platform: 'PS5', rating: 4.8,
      image: 'assets/images/elyndra.png'),
  Game(id: 3, name: 'Neon Rush', genre: 'Carreras', platform: 'PC', rating: 4.7,
      image: 'assets/images/neon_rush.jpg', status: GameStatus.completed, hours: 18),
  Game(id: 4, name: 'Neon Rift', genre: 'Acción', platform: 'Xbox', rating: 4.7,
      image: 'assets/images/neon_rift.png'),
];
