import 'package:flutter/material.dart';
import 'package:minesweeper_flutter/src/models/cell.dart';

class OpenedCellWidget extends StatelessWidget {
  final Cell cell;
  final VoidCallback onTap;
  const OpenedCellWidget({super.key, required this.cell, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade600, width: 1),
      ),
      child: Center(child: _child()),
    );
  }

  Widget _child() {
    if (cell.hasMine) {
      return const Text('💣', style: TextStyle(fontSize: 28));
    }

    if (cell.neighboringMines > 0) {
      return Text(
        '${cell.neighboringMines}',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 28,
          color: _numberColor(cell.neighboringMines),
        ),
      );
    }

    return const SizedBox();
  }

  Color _numberColor(int number) {
    switch (number) {
      case 1:
        return Colors.blue;
      case 2:
        return Colors.green;
      case 3:
        return Colors.red;
      case 4:
        return Colors.indigo;
      case 5:
        return Colors.brown;
      case 6:
        return Colors.cyan;
      case 7:
        return Colors.black;
      default:
        return Colors.grey;
    }
  }
}
