import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:tetrisapp/GameDemo/controller/game_controller_demo.dart';
import 'package:tetrisapp/GameDemo/ui/game_screen.dart';

void main() {
  testWidgets('Tetris game loads with board, score and controls', (
    WidgetTester tester,
  ) async {
    // Arrange: Build widget tree with required provider
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => GameController(),
        child: const MaterialApp(home: GameScreen()),
      ),
    );

    // Allow initial frame + timer tick
    await tester.pump();

    // ✅ Verify AppBar with Score
    expect(find.textContaining('Score:'), findsOneWidget);

    // ✅ Verify game grid exists (GridView)
    expect(find.byType(GridView), findsOneWidget);

    // ✅ Verify control buttons exist
    expect(find.byIcon(Icons.arrow_left), findsOneWidget);
    expect(find.byIcon(Icons.arrow_right), findsOneWidget);
    expect(find.byIcon(Icons.rotate_right), findsOneWidget);

    // ✅ Verify grid cells are rendered
    expect(find.byType(Container), findsWidgets);
  });

  testWidgets('Tapping movement buttons does not crash', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => GameController(),
        child: const MaterialApp(home: GameScreen()),
      ),
    );

    await tester.pump();

    // Tap left
    await tester.tap(find.byIcon(Icons.arrow_left));
    await tester.pump();

    // Tap rotate
    await tester.tap(find.byIcon(Icons.rotate_right));
    await tester.pump();

    // Tap right
    await tester.tap(find.byIcon(Icons.arrow_right));
    await tester.pump();

    // If no exception → test passes
    expect(find.byType(GameScreen), findsOneWidget);
  });
}
