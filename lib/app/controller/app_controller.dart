//
import '/src/model.dart';
//
import '/src/view.dart';

///
class AppController extends StateXController {
  //
  @override
  void initState() {
    super.initState();
    WidgetsFlutterBinding.ensureInitialized();
  }

  //
  @override
  Future<bool> initAsync() async {
    final init = await super.initAsync();
    setPathUrlStrategy();
    await SharedPrefUtils.init();
    return init;
  }
}
