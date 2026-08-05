import 'package:flutter/material.dart';
import 'package:minesweeper_flutter/src/view_models/game_view_model.dart';
import 'package:minesweeper_flutter/src/widgets/board_widget.dart';
import 'package:minesweeper_flutter/src/widgets/status_widget.dart';

class GameView extends StatelessWidget {
  GameView({super.key});

  final viewModel = GameViewModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Campo Minado')),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: viewModel,
          builder: (_, _) {
            return Column(
              children: [
                Expanded(
                  child: BoardWidget(
                    board: viewModel.board,
                    onCellTap: (row, column) {
                      viewModel.openCell(row, column);
                    },
                  ),
                ),
                StatusWidget(status: viewModel.status),
                FilledButton(
                  onPressed: viewModel.newGame,
                  child: Text('Novo jogo'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
