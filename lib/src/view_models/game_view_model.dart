import 'package:flutter/material.dart';
import 'package:minesweeper_flutter/src/engines/game_engine.dart';
import 'package:minesweeper_flutter/src/models/board.dart';
import 'package:minesweeper_flutter/src/models/status.dart';

class GameViewModel extends ChangeNotifier {
  final _engine = GameEngine();
  Status status = Status.playing;

  late Board board;

  GameViewModel() {
    newGame();
  }

  void newGame() {
    board = _engine.createBoard(rows: 9, columns: 9, mines: 10);
    status = Status.playing;
    notifyListeners();
  }

  void openCell(int row, int column) {
    final hitGame = _engine.openCell(board, row, column);
    if (hitGame) {
      status = Status.lost;
      _engine.revealAll(board);
    } else if (_engine.checkVictory(board)) {
      status = Status.won;
    }
    notifyListeners();
  }
}
