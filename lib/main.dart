import 'package:bahamas_constituent/small-widgets/app_colors.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';
import 'package:bahamas_constituent/utils/app_providers.dart';
import 'package:bahamas_constituent/utils/routes/navigator_service.dart';
import 'package:bahamas_constituent/utils/routes/route_manager.dart';
import 'package:bahamas_constituent/utils/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'data/services/storage/shared_prefrence.dart';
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
  sp = await SpUtil.getInstance();

  runApp(BahamasConstituent());
}

class BahamasConstituent extends StatelessWidget {
  const BahamasConstituent({super.key});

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
            final routes = RouteManager.getRoutes(settings) ;
            final WidgetBuilder? builder = routes[settings.name] ;
            return MaterialPageRoute(builder: builder!, settings: settings );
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