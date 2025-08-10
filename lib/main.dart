///
import '/src/model.dart';
//
import '/src/view.dart';

bool _useStateX = false;

void main() async {
  // Use the StateX package instead
  if (_useStateX) {
    runApp(const MyAppX());
  } else {
    WidgetsFlutterBinding.ensureInitialized();
    await SharedPrefUtils.init();
    setPathUrlStrategy();
    runApp(const MyApp());
  }
}

///
class MyApp extends StatefulWidget {
  ///
  const MyApp({Key? key}) : super(key: key);

  ///
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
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
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      navigatorKey: MyApp.navigatorKey,
      onGenerateRoute: router.generateRoute,
      onGenerateTitle: (_) => 'Way For Ball',
      initialRoute: '',
    );
  }
}
