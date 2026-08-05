import 'package:flutter/material.dart';
import 'package:minesweeper_flutter/src/models/cell.dart';
import 'package:minesweeper_flutter/src/widgets/closed_cell_widget.dart';
import 'package:minesweeper_flutter/src/widgets/opened_cell_widget.dart';

class CellWidget extends StatelessWidget {
  final Cell cell;
  final VoidCallback onTap;
  const CellWidget({super.key, required this.cell, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: const Color(0xFFC0C0C0),
        child: cell.isOpen
            ? OpenedCellWidget(cell: cell, onTap: onTap)
            : ClosedCellWidget(),
      ),
    );
  }
}
