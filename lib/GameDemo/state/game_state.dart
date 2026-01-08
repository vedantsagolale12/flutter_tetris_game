import '../core/tetromino.dart';

class GameState {
  final List<List<int>> board;
  final Tetromino piece;
  final int x;
  final int y;
  final bool gameOver;
  final int score;

  const GameState({
    required this.board,
    required this.piece,
    required this.x,
    required this.y,
    this.gameOver = false,
    this.score = 0,
  });

  GameState copyWith({
    List<List<int>>? board,
    Tetromino? piece,
    int? x,
    int? y,
    bool? gameOver,
    int? score,
  }) {
    return GameState(
      board: board ?? this.board,
      piece: piece ?? this.piece,
      x: x ?? this.x,
      y: y ?? this.y,
      gameOver: gameOver ?? this.gameOver,
      score: score ?? this.score,
    );
  }
}
