///
import 'package:rive/rive.dart';

import '/src/view.dart';

///
class Bird extends StatelessWidget {
  ///
  const Bird({
    Key? key,
    required this.x,
    required this.y,
  }) : super(key: key);

  ///
  final double x;

  ///
  final double y;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;
    final bool widthLarger = width > height;

    return Positioned(
      top: y,
      left: x,
      child: SizedBox(
        height: width * (widthLarger ? 0.05 : 0.2),
        width: width * (widthLarger ? 0.05 : 0.2),
        child: const RiveAnimation.asset('assets/rive/bird.riv'),
      ),
    );
  }
}
