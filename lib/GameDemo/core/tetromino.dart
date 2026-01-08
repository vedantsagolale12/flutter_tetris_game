import 'dart:math';

enum TetrominoType { I, O, T, S, Z, J, L }

class Tetromino {
  final TetrominoType type;
  final List<List<int>> shape;

  Tetromino(this.type, this.shape);

  static Tetromino random() {
    final pieces = <Tetromino>[
      Tetromino(TetrominoType.I, [
        [1, 1, 1, 1],
      ]),
      Tetromino(TetrominoType.O, [
        [1, 1],
        [1, 1],
      ]),
      Tetromino(TetrominoType.T, [
        [0, 1, 0],
        [1, 1, 1],
      ]),
      Tetromino(TetrominoType.S, [
        [1, 1, 0],
        [0, 1, 1],
      ]),
      Tetromino(TetrominoType.Z, [
        [0, 1, 1],
        [1, 1, 0],
      ]),
      Tetromino(TetrominoType.J, [
        [1, 0, 0],
        [1, 1, 1],
      ]),
      Tetromino(TetrominoType.L, [
        [0, 0, 1],
        [1, 1, 1],
      ]),
    ];
    return pieces[Random().nextInt(pieces.length)];
  }
}
