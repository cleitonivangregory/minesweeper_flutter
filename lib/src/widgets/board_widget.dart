import 'package:flutter/material.dart';
import 'package:minesweeper_flutter/src/models/board.dart';
import 'package:minesweeper_flutter/src/widgets/cell_widget.dart';

class BoardWidget extends StatelessWidget {
  final Board board;
  const BoardWidget({super.key, required this.board});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: board.columns,
      children: List.generate(board.rows * board.columns, (index) {
        final row = index ~/ board.columns;
        final column = index % board.columns;

        final cell = board.cells[row][column];

        return CellWidget(cell: cell);
      }),
    );
  }
}
