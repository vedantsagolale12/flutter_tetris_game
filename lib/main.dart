import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tetrisapp/Game/game/game_controller.dart';
import 'package:tetrisapp/Game/splash/splash_screen.dart';

// void main() {
//   runApp(
//     ChangeNotifierProvider(
//       create: (_) => GameController(),
//       child: const MaterialApp(
//         debugShowCheckedModeBanner: false,
//         home: GameScreen(),
//       ),
//     ),
//   );
// }

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => GameController(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
      ),
    ),
  );
}
