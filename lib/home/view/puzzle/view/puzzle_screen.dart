//
import 'package:animated_text_kit/animated_text_kit.dart';
//
import '/src/controller.dart';
//
import '/src/model.dart';
//
import '/src/view.dart';

import 'puzzle_widgets/widgets.dart' hide Background;

///
class PuzzleScreen extends StatefulWidget {
  ///
  const PuzzleScreen({Key? key, this.level}) : super(key: key);

  ///
  final int? level;

  @override
  _PuzzleScreenState createState() => _PuzzleScreenState();
}

class _PuzzleScreenState extends State<PuzzleScreen> {
  int playerLevel = int.parse(SharedPrefUtils.playerLevel);
  var disableTiles = true;

  @override
  void initState() {
    super.initState();
    context.read<PuzzleBloc>().add(InitPuzzle(widget.level ?? playerLevel));
  }

  @override
  Widget build(BuildContext context) {
    final double _width = MediaQuery.of(context).size.width;
    final double _height = MediaQuery.of(context).size.height;

    final bool widthLarger = _width > _height;
    final double _boardSize = PuzzleBloc.getBoardSize(context);

    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          Background(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const PuzzleTopView(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Board(
                        child: Stack(
                          children: [
                            PuzzleView(),
                            BallView(),
                          ],
                        ),
                      ),
                      if (widthLarger)
                        PuzzleBottomView(level: widget.level ?? playerLevel)
                      else
                        Container(),
                    ],
                  ),
                  if (widthLarger)
                    Container()
                  else
                    PuzzleBottomView(level: widget.level ?? playerLevel),
                ],
              ),
            ),
          ),
          BlocBuilder<BallBloc, BallState>(
            builder: (context, state) {
              if (state is BallInitial) {
                disableTiles = false;
              }
              if (state is BallRolling) {
                disableTiles = true;
              }
              if (state is BallRollComplete) {
                disableTiles = true;
              }
              return Stack(
                children: [
                  AnimatedTextKit(
                    totalRepeatCount: 1,
                    onFinished: () {
                      BlocProvider.of<TimerBloc>(context).add(TimerStarted());
                      setState(() {
                        disableTiles = false;
                      });
                    },
                    pause: const Duration(milliseconds: 4),
                    animatedTexts: [
                      ScaleAnimatedText(
                        'Ready?',
                        textStyle: const TextStyle(
                          fontSize: 70,
                          color: Colors.white,
                        ),
                        duration: const Duration(seconds: 1),
                      ),
                      ScaleAnimatedText(
                        'GO!!',
                        textStyle: const TextStyle(
                          fontSize: 70,
                          color: Colors.white,
                        ),
                        duration: const Duration(seconds: 1),
                      ),
                    ],
                  ),
                  if (disableTiles)
                    Container(
                      width: _boardSize,
                      height: _boardSize,
                      color: Colors.transparent,
                    )
                  else
                    const SizedBox.shrink()
                ],
              );
            },
          )
        ],
      ),
    );
  }
}
