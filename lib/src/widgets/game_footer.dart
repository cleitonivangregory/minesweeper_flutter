import 'package:flutter/material.dart';

class GameFooter extends StatelessWidget {
  const GameFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Campo Mina',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        Text(
          'F',
          style: TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.bold,
            fontSize: 32,
          ),
        ),
        Text('💣', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
      ],
    );
  }
}
