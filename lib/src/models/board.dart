import 'package:minesweeper_flutter/src/models/cell.dart';

class Board {
  final int rows;
  final int columns;
  final List<List<Cell>> cells;

  Board({required this.rows, required this.columns, required this.cells});
}
