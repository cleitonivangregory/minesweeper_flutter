import 'package:flutter/material.dart';
import 'package:minesweeper_flutter/src/view_models/game_view_model.dart';
import 'package:minesweeper_flutter/src/widgets/game_body.dart';
import 'package:minesweeper_flutter/src/widgets/game_footer.dart';
import 'package:minesweeper_flutter/src/widgets/game_header.dart';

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
            return Column(
              children: [
                GameHeader(viewModel: viewModel),
                Expanded(child: GameBody(viewModel: viewModel)),
                GameFooter(),
              ],
            );
          },
        ),
      ),
    );
  }
}
