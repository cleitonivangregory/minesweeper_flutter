import 'dart:math';

import 'package:minesweeper_flutter/src/models/board.dart';
import 'package:minesweeper_flutter/src/models/cell.dart';

class GameEngine {
  static const List<({int row, int column})> _directions = [
    (row: -1, column: -1),
    (row: -1, column: 0),
    (row: -1, column: 1),
    (row: 0, column: -1),
    (row: 0, column: 1),
    (row: 1, column: -1),
    (row: 1, column: 0),
    (row: 1, column: 1),
  ];

  Board createBoard({
    required int rows,
    required int columns,
    required int mines,
  }) {
    final board = Board(
      rows: rows,
      columns: columns,
      cells: _createCells(rows: rows, columns: columns),
    );

    _placeMines(board, mines);
    return board;
  }

  List<List<Cell>> _createCells({required int rows, required int columns}) {
    return List.generate(rows, (_) => List.generate(columns, (_) => Cell()));
  }

  void _placeMines(Board board, int mines) {
    final random = Random();

    int placedMines = 0;

    while (placedMines < mines) {
      final row = random.nextInt(board.rows);
      final column = random.nextInt(board.columns);

      final cell = board.cells[row][column];

      if (!cell.hasMine) {
        cell.hasMine = true;
        _incrementNeighbors(board, row, column);
        placedMines++;
      }
    }
  }

  void _incrementNeighbors(Board board, int row, int column) {
    for (final direction in _directions) {
      final newRow = row + direction.row;
      final newColumn = column + direction.column;

      if (newRow >= 0 &&
          newRow < board.rows &&
          newColumn >= 0 &&
          newColumn < board.columns) {
        board.cells[newRow][newColumn].neighboringMines++;
      }
    }
  }

  bool openCell(Board board, int row, int column) {
    final cell = board.cells[row][column];
    cell.open();
    return cell.hasMine;
  }

  void revealAll(Board board) {
    for (final row in board.cells) {
      for (final cell in row) {
        cell.open();
      }
    }
  }
}
