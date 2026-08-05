import 'package:flutter/material.dart';
import 'package:minesweeper_flutter/src/models/cell.dart';

class CellWidget extends StatelessWidget {
  final Cell cell;
  final VoidCallback onTap;
  const CellWidget({super.key, required this.cell, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: onTap, child: Center(child: _child()));
  }

  Widget _child() {
    if (!cell.isOpen) {
      return Container(color: Colors.grey);
    }
    if (cell.hasMine) {
      return const Text('💣');
    }

    if (cell.neighboringMines > 0) {
      return Text('${cell.neighboringMines}');
    }

    return const SizedBox();
  }
}
