import 'package:flutter/material.dart';
import 'package:dice_game/dice_and_button.dart';

var startGradient = AlignmentGeometry.topRight;
var endGradient = AlignmentGeometry.bottomLeft;

class GradientBackground extends StatelessWidget {
  const GradientBackground(this.gradientColors, {super.key});

  final List<Color> gradientColors;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: startGradient,
          end: endGradient,
        ),
      ),
      child: Center(child: DiceAndButton()),
    );
  }
}
