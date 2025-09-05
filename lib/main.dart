import 'dart:developer';

import 'package:bahamas_constituent/screens/my_profile/provider/my_profile_provider.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';
import 'package:bahamas_constituent/utils/app_providers.dart';
import 'package:bahamas_constituent/utils/routes/notification_services.dart';
import 'package:bahamas_constituent/utils/routes/route_manager.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:media_kit/media_kit.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'data/services/storage/shared_prefrence.dart';
import 'firebase_options.dart';

SpUtil? sp;
void lockOrientation() {
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    // DeviceOrientation.portraitDown,
  ]);
}
void systemUI() {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarBrightness: Brightness.dark,
      statusBarColor: AppColors.white,
      systemNavigationBarColor: AppColors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
}
Future<void> initStartUpServices() async {
  lockOrientation();
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  lockOrientation();
  // NotificationService().registerNotification();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  MediaKit.ensureInitialized();
  sp = await SpUtil.getInstance();
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  await messaging.requestPermission(alert: true, badge: true, sound: true);
  await NotificationService.instance.registerNotification();
  // String? token = "hhjh";
  String? token = await messaging.getToken();
  log("fcmToken ==> $token");
  sp?.putString(LocalConfig.fcmToken, token ?? '');
  runApp(BahamasConstituent());
}
class BahamasConstituent extends StatefulWidget {
  const BahamasConstituent({super.key});
  @override
  State<BahamasConstituent> createState() => _BahamasConstituentState();
}
class _BahamasConstituentState extends State<BahamasConstituent>{
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProvider.appProviders,
      child: ScreenUtilInit(
        designSize: const Size(390, 846),
        minTextAdapt: true,
        splitScreenMode: true,
        useInheritedMediaQuery: true,
        child: MaterialApp(
          title: 'Bahamas Connect',
          debugShowCheckedModeBanner: false,
          navigatorKey: NavigatorService.navigatorKey,
          initialRoute: AppRoutes.splash,
          // routes: RouteManager.getroutes(RouteSettings("/")),
          onGenerateRoute: (settings) {
            final routes = RouteManager.getRoutes(settings);
            final WidgetBuilder? builder = routes[settings.name];
            return MaterialPageRoute(builder: builder!, settings: settings);
          },
          theme: ThemeData(
            scaffoldBackgroundColor: AppColors.white,
            useMaterial3: true,
          ),
           ),
      ),
    );
  }
}
