import 'package:flutter/material.dart';
import 'package:minesweeper_flutter/src/models/game_status.dart';

class GameStatusWidget extends StatelessWidget {
  final GameStatus status;
  final VoidCallback onPressed;
  const GameStatusWidget({
    super.key,
    required this.status,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: Text(_iconText(), style: TextStyle(fontSize: 32)),
    );
  }

  String _iconText() {
    if (status == GameStatus.won) {
      return '😎';
    }
    if (status == GameStatus.lost) {
      return '😵';
    }
    return '🙂';
  }
}
