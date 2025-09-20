import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/game_bloc.dart';
import '../bloc/game_event.dart';
import '../bloc/game_state.dart';
import '../core/size_config.dart';
import 'board_area.dart';
import 'widgets/header_bar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    return BlocListener<GameBloc, GameState>(
      listenWhen: (prev, curr) => prev.status != curr.status,
      listener: (context, state) {
        if (state.status == GameStatus.won || state.status == GameStatus.draw) {
          final msg = state.status == GameStatus.won
              ? "${state.board[state.winningIndices.first]} wins!"
              : "It's a draw!";
          showGeneralDialog(
            context: context,
            barrierDismissible: true,
            barrierLabel: 'result',
            barrierColor: Colors.black54,
            transitionDuration: const Duration(milliseconds: 320),
            pageBuilder: (ctx, a1, a2) {
              return Center(
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.82,
                    padding: EdgeInsets.all(SizeConfig.w(4)),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.06),
                      borderRadius: BorderRadius.circular(SizeConfig.w(4)),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          msg,
                          style: TextStyle(
                            fontSize: SizeConfig.sp(5.2),
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: SizeConfig.h(2)),
                        ElevatedButton.icon(
                          onPressed: () {
                            context.read<GameBloc>().add(const ResetGame());
                            Navigator.of(ctx).pop();
                          },
                          icon: const Icon(Icons.replay),
                          label: Text('Play again', style: TextStyle(fontSize: SizeConfig.sp(3.8))),
                          style: ElevatedButton.styleFrom(
                            minimumSize: Size(double.infinity, SizeConfig.h(6)),
                          ),
                        ),
                        SizedBox(height: SizeConfig.h(1)),
                        TextButton(
                          onPressed: () => Navigator.of(ctx).pop(),
                          child: Text('Close', style: TextStyle(color: Colors.white70, fontSize: SizeConfig.sp(3.6))),
                        )
                      ],
                    ),
                  ),
                ),
              );
            },
            transitionBuilder: (ctx, anim, secAnim, child) {
              return FadeTransition(
                opacity: anim,
                child: ScaleTransition(
                  scale: CurvedAnimation(parent: anim, curve: Curves.easeOutBack),
                  child: child,
                ),
              );
            },
          );
        }
      },
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1F1044), Color(0xFF2B125E)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.all(SizeConfig.w(4)),
              child: Column(
                children: [
                  const HeaderBar(),
                  SizedBox(height: SizeConfig.h(3)),
                  const Expanded(child: BoardArea()),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
