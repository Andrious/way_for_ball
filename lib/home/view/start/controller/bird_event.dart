part of 'bird_bloc.dart';

///
abstract class BirdEvent {}

///
class InitializeBird extends BirdEvent {
  ///
  InitializeBird(this.context);

  ///
  final BuildContext context;
}

///
class MoveBird extends BirdEvent {}
