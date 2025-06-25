import 'dart:developer';
import 'package:bahamas_constituent/screens/my_profile/provider/my_profile_provider.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../data/services/storage/local_config.dart';
import '../../../main.dart';

class SplashProvider extends ChangeNotifier {
  Future<void> navigateToMainScreen(BuildContext context) async {
    // Navigator.pushReplacementNamed(context, RoutesList.onboadingScreen);
    final myProfileProvider = Provider.of<MyProfileProvider>(context, listen: false);
    final prefs = await SharedPreferences.getInstance();

    Future.delayed(const Duration(seconds: 3), () async {
      String? token = sp?.getString(LocalConfig.token);
      // await profileProvider.validateJWT();
      if (token != null ) {
        if(token == "SignIn"){
          Navigator.pushNamedAndRemoveUntil(
            NavigatorService.navigatorKey.currentContext!,
            // navKey.currentContext!,
            AppRoutes.signin,
                (route) => false,
          );}else {
          // myProfileProvider.validateJWT();
            Navigator.pushNamedAndRemoveUntil(
              NavigatorService.navigatorKey.currentContext!,
              // navKey.currentContext!,
            AppRoutes.dashboard,
                (route) => false,
          );
        }
//         final bool isValidated =  await profileProvider.validateJWT();
//         log("splash provider token avaiable ==> $token");
// isValidated ?
//         Navigator.pushNamedAndRemoveUntil(
//           navKey.currentContext!,
//           // navKey.currentContext!,
//           AppRoutes.dashboard,
//               (route) => false,
//         ) :   Navigator.pushNamedAndRemoveUntil(
//     navKey.currentContext!,
//   // navKey.currentContext!,
//   AppRoutes.signin,
//       (route) => false,
// );
      } else
      {
        log("splash provider token not available ==> $token");
        Navigator.pushNamedAndRemoveUntil(
          NavigatorService.navigatorKey.currentContext!,
          // navKey.currentContext!,
          AppRoutes.onBoarding,
              (route) => false,
        );
      }
    });
  }

}
