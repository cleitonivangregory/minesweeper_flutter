import 'dart:math';

import 'package:minesweeper_flutter/src/models/board.dart';
import 'package:minesweeper_flutter/src/models/cell.dart';
import 'package:minesweeper_flutter/src/models/game_status.dart';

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

      if (_validPosition(board, newRow, newColumn)) {
        board.cells[newRow][newColumn].neighboringMines++;
      }
    }
  }

  GameStatus openCell(Board board, int row, int column) {
    final cell = board.cells[row][column];
    if (!cell.isOpen) {
      cell.open();
      if (cell.hasMine) {
        _revealBombs(board);
        return GameStatus.lost;
      }
      if (cell.isEmpty) {
        _openNeighbors(board, row, column);
      }
      if (_checkVictory(board)) {
        return GameStatus.won;
      }
    }
    return GameStatus.playing;
  }

  void _openNeighbors(Board board, int row, int column) {
    for (final direction in _directions) {
      final newRow = row + direction.row;
      final newColumn = column + direction.column;

      if (_validPosition(board, newRow, newColumn)) {
        final neighbor = board.cells[newRow][newColumn];

        if (!neighbor.isOpen) {
          openCell(board, newRow, newColumn);
        }
      }
    }
  }

  void _revealBombs(Board board) {
    for (final row in board.cells) {
      for (final cell in row) {
        if (cell.hasMine) {
          cell.open();
        }
      }
    }
  }

  bool _checkVictory(Board board) {
    for (final row in board.cells) {
      for (final cell in row) {
        if (!cell.hasMine && !cell.isOpen) {
          return false;
        }
      }
    }
    return true;
  }

  bool _validPosition(Board board, int row, int column) {
    return row >= 0 &&
        row < board.rows &&
        column >= 0 &&
        column < board.columns;
  }
}
