import 'package:flutter/material.dart';
import 'package:minesweeper_flutter/src/models/status.dart';

class StatusWidget extends StatelessWidget {
  final Status status;
  const StatusWidget({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    if (status == Status.won) {
      return const Text('Você venceu!! 🎉');
    }
    if (status == Status.lost) {
      return const Text('Game Over 💣');
    }
    return SizedBox();
  }
}
