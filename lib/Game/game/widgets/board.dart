import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../game_controller.dart';
import '../block_model.dart'; // ✅ IMPORTANT
import 'board_cell.dart';

class Board extends StatelessWidget {
  const Board({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<GameController>();

    return DragTarget<BlockModel>( 
      onMove: (details) =>
          controller.updateGhost(details.offset),

      onAcceptWithDetails: (DragTargetDetails<BlockModel> details) {
        controller.placeFromDrop(details.data, details.offset);
      },

      builder: (_, __, ___) => Container(
        key: controller.boardKey,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white24),
        ),
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 8,
          ),
          itemCount: 64,
          itemBuilder: (_, i) =>
              BoardCell(row: i ~/ 8, col: i % 8),
        ),
      ),
    );
  }
}
