part of 'puzzle_bloc.dart';

///
abstract class PuzzleEvent {
  ///
  const PuzzleEvent();
}

///
class InitPuzzle extends PuzzleEvent {
  ///
  InitPuzzle(this.level);

  ///
  final int level;
}

///
class Swipe extends PuzzleEvent {
  ///
  Swipe(this.context, this.direction, this.row, this.column);

  ///
  final BuildContext context;

  ///
  final Direction direction;

  ///
  final int row;

  ///
  final int column;
}
