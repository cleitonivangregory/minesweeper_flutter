import 'package:flutter/material.dart';

class GameFooter extends StatelessWidget {
  const GameFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Campo Mina'),
            Text(
              'F',
              style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
            ),
            Text('💣'),
          ],
        ),
      ],
    );
  }
}
