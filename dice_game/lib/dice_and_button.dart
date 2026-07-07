import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math';

final randomizer = Random();
var diceNumber = 1; //begining dice number

class DiceAndButton extends StatefulWidget {
  const DiceAndButton({super.key});

  @override
  State<DiceAndButton> createState() {
    return _DiceAndButtonState();
  }
}

class _DiceAndButtonState extends State<DiceAndButton> {
  void rollDice() async {
    await HapticFeedback.lightImpact();

    setState(() {
      diceNumber = randomizer.nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset('assets/images/dice-$diceNumber.png', width: 300),
        SizedBox(height: 20),
        ElevatedButton(
          style: ElevatedButton.styleFrom(fixedSize: const Size(150, 40)),
          onPressed: rollDice,
          child: Text('Roll dice'),
        ),
      ],
    );
  }
}
