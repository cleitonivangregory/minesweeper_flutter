import 'package:flutter/material.dart';
import 'package:minesweeper_flutter/src/view_models/game_view_model.dart';
import 'package:minesweeper_flutter/src/widgets/game_status_widget.dart';

class GameHeader extends StatelessWidget {
  final GameViewModel viewModel;
  const GameHeader({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        GameStatusWidget(
          status: viewModel.status,
          onPressed: viewModel.newGame,
        ),
      ],
    );
  }
}
