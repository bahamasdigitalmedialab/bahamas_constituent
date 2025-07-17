import 'dart:developer';

import 'package:bahamas_constituent/data/services/repository/profile_repo.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';

import '../../authentication/biometric/biometric_config.dart';
import '../../authentication/biometric/biometric_helper.dart';


class MyProfileProvider with ChangeNotifier{
  final ProfileRepo _profileRepo = ProfileRepo();

  TextEditingController countryCodeController = TextEditingController();
  File? _image;
  File? get image => _image;
  String? areaName;
  List areaNameList = ["Jaipur","Nagour","Ajmer"];

  void selectArea(String area){
    areaName = area;
    notifyListeners();
  }
  Future<bool> validateJWT() async {
    final result = await _profileRepo.fetchProfileData();
    log("profile JWT token provider ==> ${result?.message}");

    if (result != null && result.message == "JWT_EXPIRED") {
      log("JWT Token Expired");
      Navigator.pushNamedAndRemoveUntil(
        NavigatorService.navigatorKey.currentContext!,
        AppRoutes.signin,
            (route) => false,
      );
    }
    else if (result?.message == "Profile Fetched Successfully") {
      log("JWT Token validated && ${result?.status}");

      final prefs = await SharedPreferences.getInstance();
      final biometricHelper = BiometricHelper();
      final canBio = await biometricHelper.canAuthenticate();
      final bool? isBiometric = prefs.getBool(BiometricConfig.isBiometricEnabled);
      log('Is Biometric available ==> $canBio');

      // if (canBio && isBiometric == true) {
      if (canBio) {
        log('Biometric available and enabled');
        final isAuthenticated = await biometricHelper.authenticate();

        if (!isAuthenticated) {
          log('Biometric failed');
          Navigator.pushNamedAndRemoveUntil(
            NavigatorService.navigatorKey.currentContext!,
            AppRoutes.signin,
                (route) => false,
              );
          return true;
        } else {
          Navigator.pushNamedAndRemoveUntil(
            NavigatorService.navigatorKey.currentContext!,
            AppRoutes.dashboard,
                (route) => false,
          );
        }
      }
      else {
        log('Navigating to dashboard');
        Navigator.pushNamedAndRemoveUntil(
          NavigatorService.navigatorKey.currentContext!,
          AppRoutes.dashboard,
              (route) => false,
        );
      }

      // Auth passed or biometric disabled

    }
    else if (result?.message == "failed") {
      log('JWT validation failed');
      Navigator.pushNamedAndRemoveUntil(
        NavigatorService.navigatorKey.currentContext!,
        AppRoutes.signin,
            (route) => false,
      );
    } else {
      log('Account deleted or Else');
      Navigator.pushNamedAndRemoveUntil(
        NavigatorService.navigatorKey.currentContext!,
        AppRoutes.signin,
            (route) => false,
      );
    }
    return true;
  }
  Future<bool> authBioCheck() async {


      final prefs = await SharedPreferences.getInstance();
      final biometricHelper = BiometricHelper();
      final canBio = await biometricHelper.canAuthenticate();
      final bool? isBiometric = prefs.getBool(BiometricConfig.isBiometricEnabled);

      if (canBio && isBiometric == true) {
        log('Biometric available and enabled');
        final isAuthenticated = await biometricHelper.authenticate();

        if (!isAuthenticated) {
          log('Biometric failed');
          Navigator.pushNamedAndRemoveUntil(
            NavigatorService.navigatorKey.currentContext!,
            AppRoutes.signin,
                (route) => false,
          );
          return false;
        }
        return false;
      }
      else {
        // log('Navigating to dashboard');
        // Navigator.pushNamedAndRemoveUntil(
        //   NavigatorService.navigatorKey.currentContext!,
        //   AppRoutes.dashboard,
        //       (route) => false,
        // );
        return true;
      }

      // Auth passed or biometric disabled



  }
//   Future<bool> validateJWT() async {
//     final result = await _profileRepo.fetchProfileData();
//     log("profile JWT token provider ==> ${result?.message}");
//     if (result != null && result.message == "JWT_EXPIRED") {
//       log("JWT Token Expired");
//
//
//       Navigator.pushNamedAndRemoveUntil(
//         NavigatorService.navigatorKey.currentContext!,
//         // navKey.currentContext!,
//         AppRoutes.signin,
//             (route) => false,
//       );
//     }
//     else if(result?.message == "Profile Fetched Successfully"){
//       log("JWT Token validated && ${result?.status}");
//       authenticate() async {
//
//         log("dashboard Opened");
//         final prefs = await SharedPreferences.getInstance();
//         final biometricHelper = BiometricHelper();
//         final canBio =  await biometricHelper.canAuthenticate();
//
//         final bool? isBiomatric = prefs.getBool(BiometricConfig.isBiometricEnabled);
//         if(canBio){
//           log('is biometric available ==> $isBiomatric and can auth true');
//           final isAuthenticated = await biometricHelper.authenticate();
//           if(isAuthenticated == false){
//             Navigator.pushNamedAndRemoveUntil(NavigatorService.navigatorKey.currentContext!, AppRoutes.signin, (route) => false,);
//           }
//         }else {
//           log('is biometric available ==> $isBiomatric and can auth false');
//           Navigator.pushNamedAndRemoveUntil(
//             NavigatorService.navigatorKey.currentContext!,
//             // navKey.currentContext!,
//             AppRoutes.dashboard,
//                 (route) => false,
//           );
//           // return null;
//         }
//       }
// authenticate();
//       // authenticate().then((value) {
//       //   Navigator.pushNamedAndRemoveUntil(
//       //     NavigatorService.navigatorKey.currentContext!,
//       //     // navKey.currentContext!,
//       //     AppRoutes.dashboard,
//       //         (route) => false,
//       //   );
//       // },);
//       // Navigator.pushNamedAndRemoveUntil(
//       //  NavigatorService.navigatorKey.currentContext!,
//       //   // navKey.currentContext!,
//       //   AppRoutes.dashboard,
//       //       (route) => false,
//       // );
//     }
//     else if(result?.message == "failed"){
//       Navigator.pushNamedAndRemoveUntil(    NavigatorService.navigatorKey.currentContext!,
//         // navKey.currentContext!,
//         AppRoutes.signin,
//             (route) => false,);
//     }
//     return true;
//   }
  Future<void> fetchProfileData() async {
    // final url = Uri.parse(BhamasaApiConstant.getprofile);
    //
    // final sp = await SharedPreferences.getInstance();
    // final token = sp.getString(LocalConfig.token); // Make sure token is saved correctly
    //
    // if (token == null || token.isEmpty) {
    //   Utils.toastMessage("Authentication token not found");
    //   return;
    // }
    //
    // final headers = {
    //   "Content-Type": "application/json",
    //   "Authorization": "Bearer $token",
    // };

      final response = await _profileRepo.fetchProfileData();

    if(response?.status && response?.message == "ProfileGet"){

    }
    else {

    }
  }

  Future getImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      _image = File(pickedFile.path);
    } else {
      _image = null;
      debugPrint('No Image selected');
    }
    notifyListeners();
  }

  bool isNotification = true;
  void updateNotification(bool notificationStatus){
    isNotification = notificationStatus;
    notifyListeners();
  }
}