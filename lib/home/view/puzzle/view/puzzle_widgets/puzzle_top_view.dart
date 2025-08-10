//
import '/src/controller.dart';

///
class PuzzleTopView extends StatefulWidget {
  ///
  const PuzzleTopView({Key? key}) : super(key: key);

  @override
  _PuzzleTopViewState createState() => _PuzzleTopViewState();
}

class _PuzzleTopViewState extends State<PuzzleTopView> {
  String time = '--';
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TimerBloc, TimerState>(
      builder: (context, state) {
        if (state is TimerRunInProgress) {
          time = state.time;
        }

        if (state is ResetTimer) {
          time = '00:00';
        }

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Text(
            time,
            style: const TextStyle(
              color: Colors.yellowAccent,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        );
      },
    );
  }
}
