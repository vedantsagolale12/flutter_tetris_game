import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../block_model.dart';
import '../game_controller.dart';

class BlockTray extends StatelessWidget {
  const BlockTray({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.watch<GameController>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: c.tray.map((b) => DraggableBlock(block: b)).toList(),
    );
  }
}

class DraggableBlock extends StatelessWidget {
  final BlockModel block;

  const DraggableBlock({super.key, required this.block});

  @override
  Widget build(BuildContext context) {
    final controller = context.read<GameController>();

    return Draggable<BlockModel>(
      data: block,
      onDragStarted: () => controller.draggingBlock = block,
      onDragEnd: (_) => controller.ghostCells.clear(),
      feedback: _BlockView(block: block, scale: 1.1),
      childWhenDragging:
          Opacity(opacity: 0.3, child: _BlockView(block: block)),
      child: _BlockView(block: block),
    );
  }
}

class _BlockView extends StatelessWidget {
  final BlockModel block;
  final double scale;

  const _BlockView({required this.block, this.scale = 1});

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: block.shape
            .map(
              (row) => Row(
                mainAxisSize: MainAxisSize.min,
                children: row
                    .map(
                      (c) => Container(
                        width: 18,
                        height: 18,
                        margin: const EdgeInsets.all(1),
                        decoration: BoxDecoration(
                          color: c == 1
                              ? block.color
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    )
                    .toList(),
              ),
            )
            .toList(),
      ),
    );
  }
}
