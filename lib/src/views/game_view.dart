import 'package:flutter/material.dart';
import 'package:minesweeper_flutter/src/view_models/game_view_model.dart';
import 'package:minesweeper_flutter/src/widgets/board_widget.dart';

class GameView extends StatelessWidget {
  GameView({super.key});

  final viewModel = GameViewModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListenableBuilder(
          listenable: viewModel,
          builder: (_, _) {
            return BoardWidget(
              board: viewModel.board,
              onCellTap: (row, column) {
                viewModel.openCell(row, column);
              },
            );
          },
        ),
      ),
    );
  }
}
