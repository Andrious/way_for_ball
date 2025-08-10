part of 'ball_bloc.dart';

///
abstract class BallState {
  ///
  const BallState();
}

///
class BallInitial extends BallState {}

///
class BallRolling extends BallState {
  ///
  BallRolling(this.ballX, this.ballY, this.ballSize);

  ///
  final double ballX;

  ///
  final double ballY;

  ///
  final double ballSize;
}

///
class BallRollComplete extends BallState {}
