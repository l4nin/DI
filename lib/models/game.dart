/// Representa un videojuego del catálogo o de la biblioteca personal.
/// El estado permite distinguir entre juegos pendientes, en curso y terminados.
class Game {
  Game({
    required this.id,
    required this.name,
    required this.genre,
    required this.platform,
    required this.rating,
    required this.image,
    this.status = GameStatus.pending,
    this.hours = 0,
  });

  final int id;
  final String name;
  final String genre;
  final String platform;
  final double rating;
  final String image;
  GameStatus status;
  int hours;
}

enum GameStatus { pending, playing, completed }

extension GameStatusLabel on GameStatus {
  String get label {
    switch (this) {
      case GameStatus.pending:
        return 'Pendiente';
      case GameStatus.playing:
        return 'Jugando';
      case GameStatus.completed:
        return 'Terminado';
    }
  }
}
