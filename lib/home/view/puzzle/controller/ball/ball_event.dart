part of 'ball_bloc.dart';

///
abstract class BallEvent {
  ///
  const BallEvent();
}

///
class InitalizeBall extends BallEvent {
  ///
  InitalizeBall(this.context);

  ///
  final BuildContext context;
}

///
class UpdateBall extends BallEvent {}

///
class UpdateLinearState extends BallEvent {}

///
class UpdateCurveState extends BallEvent {}

///
class RollBall extends BallEvent {}

///
class BallInitalize extends BallEvent {}
