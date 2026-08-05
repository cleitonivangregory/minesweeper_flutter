import 'package:flutter/material.dart';
import 'package:minesweeper_flutter/src/view_models/game_view_model.dart';
import 'package:minesweeper_flutter/src/widgets/board_widget.dart';

class GameBody extends StatelessWidget {
  final GameViewModel viewModel;
  const GameBody({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return BoardWidget(
      board: viewModel.board,
      onCellTap: (row, column) {
        viewModel.openCell(row, column);
      },
    );
  }
}
