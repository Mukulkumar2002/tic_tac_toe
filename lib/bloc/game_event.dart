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

/// Reset the whole game to initial state
class ResetGame extends GameEvent {
  const ResetGame();
}
