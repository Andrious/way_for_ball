///

//
import '/src/view.dart';

///
class StartScreen extends StatefulWidget {
  ///
  const StartScreen({Key? key}) : super(key: key);

  @override
  _StartScreenState createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  bool isSettingHovered = false;
  @override
  Widget build(BuildContext context) {
    return const Background(
      child: Material(
        color: Colors.transparent,
        shape: CircleBorder(),
        clipBehavior: Clip.hardEdge,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Logo(),
            ButtonPlay(),
            ButtonSetting(),
          ],
        ),
      ),
    );
  }
}
