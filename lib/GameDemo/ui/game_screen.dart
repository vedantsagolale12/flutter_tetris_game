import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controller/game_controller_demo.dart';
import '../core/constants.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GameController>(
      builder: (_, controller, _) {
        final state = controller.state;

        return Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            title: Text("Score: ${state.score}"),
            backgroundColor: Colors.black,
          ),
          body: Column(
            children: [
              Expanded(
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: boardCols,
                  ),
                  itemCount: boardRows * boardCols,
                  itemBuilder: (_, i) {
                    final x = i % boardCols;
                    final y = i ~/ boardCols;

                    bool active = false;
                    for (int r = 0; r < state.piece.shape.length; r++) {
                      for (int c = 0; c < state.piece.shape[r].length; c++) {
                        if (state.piece.shape[r][c] == 1 &&
                            state.x + c == x &&
                            state.y + r == y) {
                          active = true;
                        }
                      }
                    }

                    return Container(
                      margin: const EdgeInsets.all(1),
                      color: state.board[y][x] == 1 || active
                          ? Colors.cyan
                          : Colors.black12,
                    );
                  },
                ),
              ),
              if (state.gameOver)
                const Text(
                  "GAME OVER",
                  style: TextStyle(color: Colors.red, fontSize: 22),
                ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_left, color: Colors.white),
                    onPressed: controller.moveLeft,
                  ),
                  IconButton(
                    icon: const Icon(Icons.rotate_right, color: Colors.white),
                    onPressed: controller.rotate,
                  ),
                  IconButton(
                    icon: const Icon(Icons.arrow_right, color: Colors.white),
                    onPressed: controller.moveRight,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
