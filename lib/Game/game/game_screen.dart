import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tetrisapp/Game/game/animated_score.dart';
import 'package:tetrisapp/Game/game/widgets/board.dart';
import 'package:tetrisapp/Game/game/widgets/draggable_block.dart';
import 'game_controller.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GameController(),
      child: Consumer<GameController>(
        builder: (context, controller, _) {
          return Scaffold(
            backgroundColor: Colors.black,

            /* ---------------- APP BAR ---------------- */
            appBar: AppBar(
              backgroundColor: Colors.black,
              elevation: 0,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text("Score: ", style: TextStyle(color: Colors.white)),
                      AnimatedScore(
                        score: controller.score,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white, // ✅ WHITE SCORE
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "High Score: ${controller.highScore}",
                    style: const TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                ],
              ),
            ),

            /* ---------------- BODY ---------------- */
            body: Stack(
              children: [
                Column(
                  children: const [
                    SizedBox(height: 16),
                    Board(),
                    SizedBox(height: 24),
                    BlockTray(),
                  ],
                ),

                /* ---------------- GAME OVER OVERLAY ---------------- */
                if (controller.isGameOver)
                  Container(
                    color: Colors.black.withOpacity(0.85),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            "GAME OVER",
                            style: TextStyle(
                              color: Colors.redAccent,
                              fontSize: 34,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            "Final Score: ${controller.score}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.cyan,
                              foregroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 32,
                                vertical: 12,
                              ),
                            ),
                            onPressed: controller.resetGame,
                            child: const Text(
                              "PLAY AGAIN",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
