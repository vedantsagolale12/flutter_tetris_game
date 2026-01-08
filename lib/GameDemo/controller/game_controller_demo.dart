import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:tetrisapp/GameDemo/core/constants.dart';
import 'package:tetrisapp/GameDemo/core/tetromino.dart';

import '../engine/game_engine.dart';
import '../state/game_state.dart';

class GameController extends ChangeNotifier {
  late GameState state;
  Timer? _timer;

  GameController() {
    reset();
  }

  void reset() {
    state = GameState(
      board: GameEngine.emptyBoard(),
      piece: Tetromino.random(),
      x: 3,
      y: 0,
    );
    _timer?.cancel();
    _timer = Timer.periodic(gameTick, (_) => tick());
    notifyListeners();
  }

  void tick() {
    if (state.gameOver) return;

    if (GameEngine.canMove(state.board, state.piece, state.x, state.y + 1)) {
      state = state.copyWith(y: state.y + 1);
    } else {
      final merged = GameEngine.merge(
        state.board,
        state.piece,
        state.x,
        state.y,
      );
      final cleared = GameEngine.clearLines(merged);
      state = state.copyWith(
        board: cleared,
        piece: Tetromino.random(),
        x: 3,
        y: 0,
        score: state.score + 10,
      );

      if (!GameEngine.canMove(state.board, state.piece, state.x, state.y)) {
        state = state.copyWith(gameOver: true);
        _timer?.cancel();
      }
    }
    notifyListeners();
  }

  void moveLeft() {
    if (GameEngine.canMove(state.board, state.piece, state.x - 1, state.y)) {
      state = state.copyWith(x: state.x - 1);
      notifyListeners();
    }
  }

  void moveRight() {
    if (GameEngine.canMove(state.board, state.piece, state.x + 1, state.y)) {
      state = state.copyWith(x: state.x + 1);
      notifyListeners();
    }
  }

  void rotate() {
    final rotated = GameEngine.rotate(state.piece);
    if (GameEngine.canMove(state.board, rotated, state.x, state.y)) {
      state = state.copyWith(piece: rotated);
      notifyListeners();
    }
  }
}
