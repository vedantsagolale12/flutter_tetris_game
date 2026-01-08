import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'block_model.dart';

class GameController extends ChangeNotifier {
  static const int size = 8;
  static const double cellSize = 40;

  final boardKey = GlobalKey();
  bool isGameOver = false;

  List<List<Color?>> board = List.generate(
    size,
    (_) => List.filled(size, null),
  );

  Set<Point<int>> ghostCells = {};
  BlockModel? draggingBlock;

  int score = 0;
  int highScore = 0;

  final List<BlockModel> tray = [];

  GameController() {
    _loadHighScore();
    _generateTray();
  }

  /* ---------------- HIGH SCORE ---------------- */

  Future<void> _loadHighScore() async {
    final prefs = await SharedPreferences.getInstance();
    highScore = prefs.getInt('high_score') ?? 0;
    notifyListeners();
  }

  Future<void> _saveHighScore() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('high_score', highScore);
  }

  bool hasAnyValidMove() {
    for (final block in tray) {
      for (int r = 0; r < size; r++) {
        for (int c = 0; c < size; c++) {
          if (canPlace(block, r, c)) {
            return true;
          }
        }
      }
    }
    return false;
  }

  void _updateScore(int value) {
    score += value;
    if (score > highScore) {
      highScore = score;
      _saveHighScore();
    }
    notifyListeners();
  }

  /* ---------------- BLOCK LOGIC ---------------- */

  void _generateTray() {
    tray
      ..clear()
      ..addAll(List.generate(3, (_) => _randomBlock()));
    notifyListeners();
  }

  BlockModel _randomBlock() {
    final shapes = [
      [
        [1, 1],
        [1, 1],
      ],
      [
        [1, 1, 1],
      ],
      [
        [1],
        [1],
        [1],
      ],
      [
        [1, 1, 0],
        [0, 1, 1],
      ],
    ];

    final colors = [
      Colors.cyan,
      Colors.orange,
      Colors.green,
      Colors.pink,
      Colors.purple,
    ];

    return BlockModel(
      shape: shapes[Random().nextInt(shapes.length)],
      color: colors[Random().nextInt(colors.length)],
    );
  }

  bool canPlace(BlockModel block, int row, int col) {
    for (int r = 0; r < block.shape.length; r++) {
      for (int c = 0; c < block.shape[r].length; c++) {
        if (block.shape[r][c] == 1) {
          final nr = row + r;
          final nc = col + c;
          if (nr < 0 ||
              nc < 0 ||
              nr >= size ||
              nc >= size ||
              board[nr][nc] != null) {
            return false;
          }
        }
      }
    }
    return true;
  }

  Point<int>? findSnap(BlockModel block, int row, int col) {
    for (int r = row - 1; r <= row + 1; r++) {
      for (int c = col - 1; c <= col + 1; c++) {
        if (canPlace(block, r, c)) {
          return Point(r, c);
        }
      }
    }
    return null;
  }

  void updateGhost(Offset globalPos) {
    if (draggingBlock == null) return;

    final box = boardKey.currentContext!.findRenderObject() as RenderBox;
    final local = box.globalToLocal(globalPos);

    final row = (local.dy / cellSize).floor();
    final col = (local.dx / cellSize).floor();

    final snap = findSnap(draggingBlock!, row, col);

    ghostCells.clear();

    if (snap != null) {
      for (int r = 0; r < draggingBlock!.shape.length; r++) {
        for (int c = 0; c < draggingBlock!.shape[r].length; c++) {
          if (draggingBlock!.shape[r][c] == 1) {
            ghostCells.add(Point(snap.x + r, snap.y + c));
          }
        }
      }
    }
    notifyListeners();
  }

  void placeFromDrop(BlockModel block, Offset globalPos) {
    draggingBlock = null;
    ghostCells.clear();

    final box = boardKey.currentContext!.findRenderObject() as RenderBox;
    final local = box.globalToLocal(globalPos);

    final row = (local.dy / cellSize).floor();
    final col = (local.dx / cellSize).floor();

    final snap = findSnap(block, row, col);
    if (snap == null) return;

    for (int r = 0; r < block.shape.length; r++) {
      for (int c = 0; c < block.shape[r].length; c++) {
        if (block.shape[r][c] == 1) {
          board[snap.x + r][snap.y + c] = block.color;
        }
      }
    }

    HapticFeedback.lightImpact();

    tray.remove(block);
    _updateScore(10);

    _clearLines();


    if (tray.isEmpty) {
      _generateTray();
    }

    // 🔴 GAME OVER CHECK
    if (!hasAnyValidMove()) {
      _onGameOver();
    }

    notifyListeners();
  }

  void _onGameOver() {
    isGameOver = true;
    notifyListeners();
  }

  void _clearRows() {
    for (int i = 0; i < size; i++) {
      if (board[i].every((c) => c != null)) {
        board[i] = List.filled(size, null);
        _updateScore(50); // ✅ row clear bonus
      }
    }
  }

  void _clearLines() {
    // ✅ Clear rows
    for (int r = 0; r < size; r++) {
      if (board[r].every((cell) => cell != null)) {
        board[r] = List.filled(size, null);
        _updateScore(50); // Row bonus
      }
    }

    // ✅ Clear columns
    for (int c = 0; c < size; c++) {
      bool fullColumn = true;

      for (int r = 0; r < size; r++) {
        if (board[r][c] == null) {
          fullColumn = false;
          break;
        }
      }

      if (fullColumn) {
        for (int r = 0; r < size; r++) {
          board[r][c] = null;
        }
        _updateScore(50); // Column bonus
      }
    }
  }

  void resetGame() {
    board = List.generate(size, (_) => List.filled(size, null));
    score = 0;
    isGameOver = false;
    ghostCells.clear();
    tray.clear();
    _generateTray();
    notifyListeners();
  }
}
