import 'dart:convert';
import 'dart:developer';

import 'package:bahamas_constituent/data/services/repository/profile_repo.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../data/services/api/api_constants.dart';
import '../../../data/services/network/networkapiServices.dart';
import '../../../data/services/storage/local_config.dart';
import '../../../utils/utils.dart';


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
        // navKey.currentContext!,
        AppRoutes.signin,
            (route) => false,
      );
    }
    else if(result != null && result.message == "ProfileGet"){
      log("JWT Token validated && ${result.status}");
      Navigator.pushNamedAndRemoveUntil(
       NavigatorService.navigatorKey.currentContext!,
        // navKey.currentContext!,
        AppRoutes.dashboard,
            (route) => false,
      );
    }
    return true;
  }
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