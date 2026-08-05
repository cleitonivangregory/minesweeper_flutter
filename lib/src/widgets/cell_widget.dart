import 'package:flutter/material.dart';
import 'package:minesweeper_flutter/src/models/cell.dart';

class CellWidget extends StatelessWidget {
  final Cell cell;
  const CellWidget({super.key, required this.cell});

  @override
  Widget build(BuildContext context) {
    if (cell.hasMine) {
      return const Text('💣');
    }

    if (cell.neighboringMines > 0) {
      return Text('${cell.neighboringMines}');
    }

    return const SizedBox();
  }
}
