//
import '/src/controller.dart';
//
import '/src/model.dart';
//
import '/src/view.dart';

///
class MyAppX extends StatefulWidget {
  ///
  const MyAppX({Key? key}) : super(key: key);

  ///
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  AppStateX createState() => _MyAppStateX();
}

class _MyAppStateX extends AppStateX<MyAppX> {
  //
  _MyAppStateX() : super(controller: AppController());

  ///
  AppRouter router = AppRouter();

  @override
  void initState() {
    super.initState();
    SharedPrefUtils.volume = '66';
    SharedPrefUtils.playerLevel = '0';

    final userPrefs = SharedPrefUtils.getAllUserPrefs();
    log(jsonEncode(userPrefs));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: MyAppX.navigatorKey,
      initialRoute: '',
      onGenerateRoute: router.generateRoute,
      onGenerateTitle: (_) => 'Way For Ball',
      theme: ThemeData(primarySwatch: Colors.blue),
      debugShowCheckedModeBanner: false,
    );
  }
}
