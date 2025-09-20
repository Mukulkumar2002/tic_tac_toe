import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/game_bloc.dart';
import '../../bloc/game_event.dart';
import '../../bloc/game_state.dart';
import '../../core/size_config.dart';

class HeaderBar extends StatelessWidget {
  const HeaderBar({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<GameBloc>().state;

    String statusText;
    switch (state.status) {
      case GameStatus.won:
        statusText = "${state.board[state.winningIndices.first]} wins";
        break;
      case GameStatus.draw:
        statusText = "It's a draw";
        break;
      default:
        statusText = "${state.currentPlayer}'s turn";
    }

    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                'Tic Tac Toe',
                style: TextStyle(
                  fontSize: SizeConfig.sp(6.0),
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  statusText,
                  style: TextStyle(
                      fontSize: SizeConfig.sp(3.6), color: Colors.white70),
                ),
                SizedBox(height: SizeConfig.h(0.6)),
                ElevatedButton.icon(
                  onPressed: () =>
                      context.read<GameBloc>().add(const ResetGame()),
                  icon: const Icon(Icons.restart_alt),
                  label: Text('Restart',
                      style: TextStyle(fontSize: SizeConfig.sp(3.6))),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.w(3.5),
                        vertical: SizeConfig.h(1)),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(SizeConfig.w(2))),
                  ),
                ),
              ],
            )
          ],
        ),
        SizedBox(height: SizeConfig.h(2)),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _scoreBox("X Wins", state.xScore, Colors.redAccent),
            _scoreBox("O Wins", state.oScore, Colors.lightBlueAccent),
            _scoreBox("Draws", state.drawScore, Colors.amberAccent),
          ],
        ),
      ],
    );
  }

  Widget _scoreBox(String label, int score, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.w(4), vertical: SizeConfig.h(1)),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(SizeConfig.w(2)),
        border: Border.all(color: color.withOpacity(0.6), width: 1),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
                fontSize: SizeConfig.sp(3.4),
                fontWeight: FontWeight.bold,
                color: color),
          ),
          Text(
            "$score",
            style: TextStyle(
                fontSize: SizeConfig.sp(4.2),
                fontWeight: FontWeight.w600,
                color: Colors.white),
          ),
        ],
      ),
    );
  }
}
