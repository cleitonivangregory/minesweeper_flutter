import 'package:flutter/material.dart';
import 'package:minesweeper_flutter/src/engines/game_engine.dart';
import 'package:minesweeper_flutter/src/models/board.dart';
import 'package:minesweeper_flutter/src/models/game_status.dart';

class GameViewModel extends ChangeNotifier {
  final _engine = GameEngine();
  GameStatus status = GameStatus.playing;

  late Board board;

  GameViewModel() {
    newGame();
  }

  void newGame() {
    board = _engine.createBoard(rows: 9, columns: 9, mines: 10);
    status = GameStatus.playing;
    notifyListeners();
  }

  void openCell(int row, int column) {
    if (_playing) {
      status = _engine.openCell(board, row, column);
      notifyListeners();
    }
  }

  bool get _playing => ![GameStatus.won, GameStatus.lost].contains(status);
}
