import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../game_controller.dart';

class BoardCell extends StatelessWidget {
  final int row;
  final int col;

  const BoardCell({super.key, required this.row, required this.col});

  @override
  Widget build(BuildContext context) {
    final c = context.watch<GameController>();
    final color = c.board[row][col];

    final isGhost = c.ghostCells.contains(Point(row, col));

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: color ??
            (isGhost ? Colors.white24 : Colors.grey.shade900),
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }
}
