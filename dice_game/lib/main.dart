import 'package:flutter/material.dart';
import 'package:dice_game/gradient_background.dart';

void main() {
  runApp(const MyApp());
}

List<Color> gradientColors = [Colors.white, Colors.indigo];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(body: GradientBackground(gradientColors)),
      debugShowCheckedModeBanner: false,
    );
  }
}
