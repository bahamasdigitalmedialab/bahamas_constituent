import 'dart:developer';
import 'package:bahamas_constituent/screens/my_profile/provider/my_profile_provider.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';

class SplashProvider extends ChangeNotifier {
  Future<void> navigateToMainScreen(BuildContext context) async {
    // Navigator.pushReplacementNamed(context, RoutesList.onboadingScreen);
    final myProfileProvider = Provider.of<MyProfileProvider>(context, listen: false);
    final isRemember =  sp?.getBool(LocalConfig.isRememberMeChecked);

      String? token = sp?.getString(LocalConfig.token);
    final prefs = await SharedPreferences.getInstance();

    Future.delayed(const Duration(seconds: 2), () async {
      // await profileProvider.validateJWT();
      if (token != null ) {
        if(token == "SignIn"){
          Navigator.pushNamedAndRemoveUntil(
            NavigatorService.navigatorKey.currentContext!,
            // navKey.currentContext!,
            AppRoutes.signin,
                (route) => false,
          );
        }else {
          if(isRemember ?? false){
          myProfileProvider.validateJWT();}else {
            Navigator.pushNamedAndRemoveUntil(
              NavigatorService.navigatorKey.currentContext!,
              // navKey.currentContext!,
              AppRoutes.signin,
                  (route) => false,
            );
          }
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
