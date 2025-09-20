import 'package:equatable/equatable.dart';

enum GameStatus { playing, draw, won }

class GameState extends Equatable {
  final List<String> board;
  final String currentPlayer;
  final GameStatus status;
  final List<int> winningIndices;

  final int xScore;
  final int oScore;
  final int drawScore;

  const GameState({
    this.board = const ['', '', '', '', '', '', '', '', ''],
    this.currentPlayer = 'X',
    this.status = GameStatus.playing,
    this.winningIndices = const [],
    this.xScore = 0,
    this.oScore = 0,
    this.drawScore = 0,
  });

  GameState copyWith({
    List<String>? board,
    String? currentPlayer,
    GameStatus? status,
    List<int>? winningIndices,
    int? xScore,
    int? oScore,
    int? drawScore,
  }) {
    return GameState(
      board: board ?? this.board,
      currentPlayer: currentPlayer ?? this.currentPlayer,
      status: status ?? this.status,
      winningIndices: winningIndices ?? this.winningIndices,
      xScore: xScore ?? this.xScore,
      oScore: oScore ?? this.oScore,
      drawScore: drawScore ?? this.drawScore,
    );
  }

  @override
  List<Object> get props =>
      [board, currentPlayer, status, winningIndices, xScore, oScore, drawScore];
}
