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
    final hitGame = _engine.openCell(board, row, column);
    if (hitGame) {
      _engine.revealAll(board);
    }
    notifyListeners();
  }
}
