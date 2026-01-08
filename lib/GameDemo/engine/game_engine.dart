import 'package:tetrisapp/GameDemo/core/constants.dart';
import 'package:tetrisapp/GameDemo/core/tetromino.dart';
import 'package:tetrisapp/GameDemo/core/utils.dart';

class GameEngine {
  static List<List<int>> emptyBoard() =>
      List.generate(boardRows, (_) => List.filled(boardCols, 0));

  static bool canMove(List<List<int>> board, Tetromino piece, int x, int y) {
    for (int r = 0; r < piece.shape.length; r++) {
      for (int c = 0; c < piece.shape[r].length; c++) {
        if (piece.shape[r][c] == 1) {
          final nx = x + c;
          final ny = y + r;
          if (nx < 0 ||
              nx >= boardCols ||
              ny >= boardRows ||
              (ny >= 0 && board[ny][nx] == 1)) {
            return false;
          }
        }
      }
    }
    return true;
  }

  static List<List<int>> merge(
    List<List<int>> board,
    Tetromino piece,
    int x,
    int y,
  ) {
    final newBoard = board.map((r) => [...r]).toList();
    for (int r = 0; r < piece.shape.length; r++) {
      for (int c = 0; c < piece.shape[r].length; c++) {
        if (piece.shape[r][c] == 1) {
          newBoard[y + r][x + c] = 1;
        }
      }
    }
    return newBoard;
  }

  static List<List<int>> clearLines(List<List<int>> board) {
    final cleared = board.where((row) => row.any((c) => c == 0)).toList();
    while (cleared.length < boardRows) {
      cleared.insert(0, List.filled(boardCols, 0));
    }
    return cleared;
  }

  static Tetromino rotate(Tetromino piece) =>
      Tetromino(piece.type, rotateMatrix(piece.shape));
}
