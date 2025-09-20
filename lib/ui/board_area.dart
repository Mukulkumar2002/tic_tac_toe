import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/game_bloc.dart';
import '../bloc/game_state.dart';
import '../bloc/game_event.dart';
import '../core/size_config.dart';
import 'widgets/animated_cell.dart';
import 'widgets/winning_line_painter.dart';
import 'widgets/legend_row.dart';

class BoardArea extends StatelessWidget {
  const BoardArea({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameBloc, GameState>(
      builder: (context, state) {
        return LayoutBuilder(builder: (context, constraints) {
          // Use the smallest side so board is square and fits
          final boardSize = constraints.biggest.shortestSide;
          // keep some dynamic padding inside the board
          final gridPadding = boardSize * 0.04;
          // cell size = (boardSize - totalSpacing) / 3
          final spacing = boardSize * 0.04; // approximate spacing used
          final cellSize = (boardSize - gridPadding * 2 - spacing * 2) / 3;

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: boardSize,
                height: boardSize,
                child: Stack(
                  children: [
                    GridView.builder(
                      padding: EdgeInsets.all(gridPadding),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        childAspectRatio: 1,
                        crossAxisSpacing: boardSize * 0.02,
                        mainAxisSpacing: boardSize * 0.02,
                      ),
                      itemCount: 9,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final val = state.board[index];
                        final isWinning = state.winningIndices.contains(index);
                        return GestureDetector(
                          onTap: () => context.read<GameBloc>().add(CellTapped(index)),
                          child: AnimatedCell(
                            value: val,
                            isWinning: isWinning,
                            cellSize: cellSize,
                          ),
                        );
                      },
                    ),
                    // Winning line overlay (drawn when won)
                    if (state.status == GameStatus.won)
                      CustomPaint(
                        size: Size.infinite,
                        painter: WinningLinePainter(state.winningIndices),
                      ),
                  ],
                ),
              ),
              SizedBox(height: SizeConfig.h(2)),
              const LegendRow(),
            ],
          );
        });
      },
    );
  }
}
