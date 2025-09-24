import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart'; // add google_fonts in pubspec.yaml
import '../../bloc/game_bloc.dart';
import '../../bloc/game_event.dart';
import '../../bloc/game_state.dart';
import '../../core/size_config.dart';

class HeaderBar extends StatelessWidget {
  const HeaderBar({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<GameBloc>().state;

    // Turn / Status Text
    String statusText;
    switch (state.status) {
      case GameStatus.won:
        statusText = "${state.board[state.winningIndices.first]} Wins!";
        break;
      case GameStatus.draw:
        statusText = "It's a Draw!";
        break;
      default:
        statusText = "${state.currentPlayer}'s Turn";
    }

    return Column(
      children: [
        // --- TITLE ---
        Padding(
          padding: EdgeInsets.only(top: SizeConfig.h(1)),
          child: ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Colors.pinkAccent, Colors.deepPurpleAccent, Colors.blueAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ).createShader(bounds),
            child: Text(
              'TIC TAC TOE',
              style: GoogleFonts.orbitron(
                textStyle: TextStyle(
                  fontSize: SizeConfig.sp(9),
                  fontWeight: FontWeight.w900,
                  color: Colors.white, // replaced by gradient
                  letterSpacing: 3,
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: SizeConfig.h(3)),

        // --- CONTROLS ROW ---
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _actionButton(
              context,
              icon: Icons.restart_alt,
              label: "Restart",
              color: Colors.blueAccent,
              onPressed: () =>
                  context.read<GameBloc>().add(const ResetGame()),
            ),
            // Turn / Status pill
            Expanded(
              child: Center(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.w(4),
                    vertical: SizeConfig.h(1.2),
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(SizeConfig.w(4)),
                    border: Border.all(color: Colors.white30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Text(
                    statusText,
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: SizeConfig.sp(4.4),
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            _actionButton(
              context,
              icon: Icons.delete_forever,
              label: "Reset",
              color: Colors.redAccent,
              onPressed: () =>
                  context.read<GameBloc>().add(const ResetScores()),
            ),
          ],
        ),
        SizedBox(height: SizeConfig.h(3)),

        // --- SCOREBOARD ROW ---
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _scoreCard("X Wins", state.xScore, Colors.redAccent),
            _scoreCard("O Wins", state.oScore, Colors.lightBlueAccent),
            _scoreCard("Draws", state.drawScore, Colors.amber),
          ],
        ),
      ],
    );
  }

  /// Symmetric Action Button (fixed width for both buttons)
  Widget _actionButton(
      BuildContext context, {
        required IconData icon,
        required String label,
        required Color color,
        required VoidCallback onPressed,
      }) {
    return SizedBox(
      width: SizeConfig.w(28), // fixed equal width
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: SizeConfig.sp(4)),
        label: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            style: TextStyle(fontSize: SizeConfig.sp(3.6)),
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color.withOpacity(0.9),
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(
            vertical: SizeConfig.h(1.2),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(SizeConfig.w(3)),
          ),
          elevation: 5,
          shadowColor: color.withOpacity(0.6),
        ),
      ),
    );
  }

  /// Score Card
  Widget _scoreCard(String label, int score, Color color) {
    return Container(
      width: SizeConfig.w(26),
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.w(2.5),
        vertical: SizeConfig.h(1.8),
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withOpacity(0.25), color.withOpacity(0.05)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(SizeConfig.w(4)),
        border: Border.all(color: color.withOpacity(0.4), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.35),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: SizeConfig.sp(3.5),
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
          SizedBox(height: SizeConfig.h(0.8)),
          Text(
            "$score",
            style: GoogleFonts.orbitron(
              textStyle: TextStyle(
                fontSize: SizeConfig.sp(5.5),
                fontWeight: FontWeight.w900,
                color: Colors.white,
                shadows: [
                  Shadow(
                    color: color.withOpacity(0.7),
                    blurRadius: 8,
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
