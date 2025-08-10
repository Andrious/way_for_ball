import 'dart:math';

// import 'package:way_for_ball/interface/start/start_widgets/bird.dart';

///
import '/src/view.dart';

///
class BirdContainer extends StatefulWidget {
  ///
  const BirdContainer({Key? key, required this.x, required this.y})
      : super(key: key);

  ///
  final double x;

  ///
  final double y;

  @override
  State<BirdContainer> createState() => _BirdContainerState();
}

class _BirdContainerState extends State<BirdContainer> {
  @override
  Widget build(BuildContext context) {
    return getBirds(context);
  }

  Widget getBirds(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;
    final bool widthLarger = width > height;

    final List<Widget> birds = [];
    for (final i in List.generate(4, (_) => _)) {
      final random = Random(i);

      birds.add(
        Bird(
          x: widget.x * (i + 1),
          y: widget.y * ((widthLarger ? 0.2 : 0.5) + random.nextDouble()),
        ),
      );
    }

    return Stack(children: birds);
  }
}
