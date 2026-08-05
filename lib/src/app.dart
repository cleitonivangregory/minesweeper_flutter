import 'package:flutter/material.dart';
import 'package:minesweeper_flutter/src/views/game_view.dart';

class MinesweeperApp extends StatelessWidget {
  const MinesweeperApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: GameView());
  }
}
