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

      if (_isValidPosition(board, newRow, newColumn)) {
        board.cells[newRow][newColumn].neighboringMines++;
      }
    }
  }

  bool openCell(Board board, int row, int column) {
    final cell = board.cells[row][column];
    cell.open();
    if (cell.isEmpty) {
      _openNeighbors(board, row, column);
    }
    return cell.hasMine;
  }

  void _openNeighbors(Board board, int row, int column) {
    for (final direction in _directions) {
      final newRow = row + direction.row;
      final newColumn = column + direction.column;

      if (_isValidPosition(board, newRow, newColumn)) {
        final neighbor = board.cells[newRow][newColumn];

        if (!neighbor.isOpen) {
          openCell(board, newRow, newColumn);
        }
      }
    }
  }

  void revealAll(Board board) {
    for (final row in board.cells) {
      for (final cell in row) {
        cell.open();
      }
    }
  }

  bool checkVictory(Board board) {
    for (final row in board.cells) {
      for (final cell in row) {
        if (!cell.hasMine && !cell.isOpen) {
          return false;
        }
      }
    }
    return true;
  }

  bool _isValidPosition(Board board, int row, int column) {
    return row >= 0 &&
        row < board.rows &&
        column >= 0 &&
        column < board.columns;
  }
}
