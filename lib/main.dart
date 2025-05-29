import 'package:bahamas_constituent/small-widgets/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'core/routes/route_manager.dart';
import 'core/routes/routes.dart';
import 'core/navigator_service/navigator_service.dart';
import 'module/authentication/provider/authentication_provider.dart';
import 'module/change_password/provider/change_password_provider.dart';
import 'module/home/provider/dashboard_provider.dart';
import 'module/massage/provider/massage_provider.dart';
import 'module/mp_team/provider/mp_team_provider.dart';
import 'module/my_profile/provider/my_profile_provider.dart';
import 'module/onBoarding/provider/on_boarding_provider.dart';
import 'module/polls_and_surveys/provider/polls_provider.dart';
import 'module/splash/provider/splash_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(BahamasConstituent());
}

class BahamasConstituent extends StatefulWidget {
  const BahamasConstituent({super.key});

  @override
  State<BahamasConstituent> createState() => _BahamasConnectState();
}

class _BahamasConnectState extends State<BahamasConstituent> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => SplashProvider()),
        ChangeNotifierProvider(create: (context) => OnBoardingProvider()),
        ChangeNotifierProvider(create: (context) => AuthenticationProvider()),
         ChangeNotifierProvider(create: (context) => DashboardProvider()),
         ChangeNotifierProvider(create: (context) => MpTeamProvider()),
         ChangeNotifierProvider(create: (context) => GroupListProvider()),
        ChangeNotifierProvider(create: (context) => PollsSurveysProvider()),
         ChangeNotifierProvider(create: (context) => MyProfileProvider()),
         ChangeNotifierProvider(create: (context) => ChangePasswordProvider()),
      ],
      child: MaterialApp(
          title: 'Bahamas Connect',
          debugShowCheckedModeBanner: false,
          navigatorKey: NavigatorService.navigatorKey,
          initialRoute: AppRoutes.splash,
          routes: RouteManager.routes,
          theme: ThemeData(
            scaffoldBackgroundColor: AppColors.white,
            useMaterial3: true,
          )
      ),
    );
  }
}