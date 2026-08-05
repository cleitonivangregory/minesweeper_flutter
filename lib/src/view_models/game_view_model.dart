import 'package:flutter/material.dart';
import 'package:minesweeper_flutter/src/engines/game_engine.dart';
import 'package:minesweeper_flutter/src/models/board.dart';

class GameViewModel extends ChangeNotifier {
  final _engine = GameEngine();

  late final Board board;

  GameViewModel() {
    board = _engine.createBoard(rows: 9, columns: 9, mines: 10);
  }

  void openCell(int row, int column) {
    final cell = board.cells[row][column];
    cell.open();
    notifyListeners();
  }
}
