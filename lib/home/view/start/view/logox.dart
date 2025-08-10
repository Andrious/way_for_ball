///
import '/src/view.dart';

///
class Logo extends StatelessWidget {
  ///
  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.transparent,
      // clipBehavior: Clip.hardEdge,
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.90,
        child: SvgPicture.asset(
          'assets/images/way_for_ball.svg',
        ),
      ),
    );
  }
}
