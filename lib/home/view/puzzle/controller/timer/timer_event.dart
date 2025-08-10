part of 'timer_bloc.dart';

///
abstract class TimerEvent {
  ///
  const TimerEvent();
}

///
class TimerStarted extends TimerEvent {}

///
class TimerReset extends TimerEvent {
  ///
  const TimerReset({required this.moveCounter});

  ///
  final int moveCounter;
}

///
class TimerStop extends TimerEvent {}

///
class TimerTicked extends TimerEvent {}
