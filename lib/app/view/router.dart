//
import '/src/controller.dart';
//
import '/src/view.dart';

///
class AppRouter {
  ///
  Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => PuzzleBloc(),
              ),
              BlocProvider(
                create: (context) => BallBloc(),
              ),
              BlocProvider(
                create: (context) => BirdBloc(),
              ),
            ],
            child: const StartScreen(),
          ),
          settings: settings,
        );
      case Screens.puzzle_screen:
        final int? level = settings.arguments as int?;
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => PuzzleBloc(),
              ),
              BlocProvider(
                create: (context) => BallBloc(),
              ),
              BlocProvider(
                create: (context) => BirdBloc(),
              ),
              BlocProvider(
                create: (context) => TimerBloc(),
              ),
            ],
            child: PuzzleScreen(level: level),
          ),
          settings: settings,
        );

      default:
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => PuzzleBloc(),
              ),
              BlocProvider(
                create: (context) => BallBloc(),
              ),
              BlocProvider(
                create: (context) => BirdBloc(),
              ),
            ],
            child: const StartScreen(),
          ),
          settings: settings,
        );
    }
  }
}
