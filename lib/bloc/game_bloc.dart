import 'package:flutter_bloc/flutter_bloc.dart';
import 'game_event.dart';
import 'game_state.dart';

class GameBloc extends Bloc<GameEvent, GameState> {
  GameBloc() : super(const GameState()) {
    on<CellTapped>(_onCellTapped);
    on<ResetGame>(_onResetGame);
    on<ResetScores>(_onResetScores);
  }

  void _onCellTapped(CellTapped event, Emitter<GameState> emit) {
    if (state.status != GameStatus.playing) return;
    if (state.board[event.index].isNotEmpty) return;

    final newBoard = List<String>.from(state.board);
    newBoard[event.index] = state.currentPlayer;

    final winnerCombo = _findWinner(newBoard);
    if (winnerCombo != null) {
      final winner = state.currentPlayer;
      emit(state.copyWith(
        board: newBoard,
        status: GameStatus.won,
        winningIndices: winnerCombo,
        xScore: winner == 'X' ? state.xScore + 1 : state.xScore,
        oScore: winner == 'O' ? state.oScore + 1 : state.oScore,
      ));
      return;
    }

    if (!newBoard.contains('')) {
      emit(state.copyWith(
        board: newBoard,
        status: GameStatus.draw,
        drawScore: state.drawScore + 1,
      ));
      return;
    }

    final next = state.currentPlayer == 'X' ? 'O' : 'X';
    emit(state.copyWith(board: newBoard, currentPlayer: next));
  }

  void _onResetGame(ResetGame event, Emitter<GameState> emit) {
    // Reset only the board, keep scores
    emit(GameState(
      xScore: state.xScore,
      oScore: state.oScore,
      drawScore: state.drawScore,
    ));
  }

  void _onResetScores(ResetScores event, Emitter<GameState> emit) {
    // Reset board & scores
    emit(const GameState());
  }

  List<int>? _findWinner(List<String> b) {
    const lines = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (var l in lines) {
      final a = l[0], bIdx = l[1], c = l[2];
      if (b[a].isNotEmpty && b[a] == b[bIdx] && b[bIdx] == b[c]) {
        return [a, bIdx, c];
      }
    }
    return null;
  }
}
