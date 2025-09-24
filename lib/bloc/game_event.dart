import 'package:equatable/equatable.dart';

abstract class GameEvent extends Equatable {
  const GameEvent();

  @override
  List<Object> get props => [];
}

/// User tapped a cell (0..8)
class CellTapped extends GameEvent {
  final int index;
  const CellTapped(this.index);

  @override
  List<Object> get props => [index];
}

/// Reset the whole board but keep scores
class ResetGame extends GameEvent {
  const ResetGame();
}

/// Reset scores (X, O, Draw) to zero
class ResetScores extends GameEvent {
  const ResetScores();
}
