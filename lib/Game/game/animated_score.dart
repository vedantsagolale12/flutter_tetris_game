import 'package:flutter/material.dart';

class AnimatedScore extends StatelessWidget {
  final int score;
  final TextStyle? style;

  const AnimatedScore({super.key, required this.score, this.style});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<int>(
      tween: IntTween(begin: 0, end: score),
      duration: const Duration(milliseconds: 400),
      builder: (_, value, __) {
        return Text(
          value.toString(),
          style:
              style ??
              const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        );
      },
    );
  }
}
