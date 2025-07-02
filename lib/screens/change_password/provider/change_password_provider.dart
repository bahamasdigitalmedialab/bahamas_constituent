import 'dart:developer';
import 'package:bahamas_constituent/utils/routes/navigator_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../data/services/repository/auth_repo.dart';
import '../../../data/services/storage/local_config.dart';
import '../../../main.dart';
import '../../../utils/routes/routes.dart';
import '../../../utils/utils.dart';
import '../../authentication/biometric/biometric_config.dart';

class ChangePasswordProvider extends ChangeNotifier {
  TextEditingController oldPasswordController = TextEditingController();
  TextEditingController newPasswordContoller = TextEditingController();
  TextEditingController reEnterNewPassController = TextEditingController();


  bool isCurrentPassStatus = true;
  bool isNewPassStatus = true;
  bool isReEnterNewPassStatus = true;
  changeCurrentPassStatus() {
    isCurrentPassStatus = !isCurrentPassStatus;
    notifyListeners();
  }

  changeNewPassStatus() {
    isNewPassStatus = !isNewPassStatus;
    notifyListeners();
  }

  changeReEnterNewPassStatus() {
    isReEnterNewPassStatus = !isReEnterNewPassStatus;
    notifyListeners();
  }
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(bool value){
    _isLoading = value;
    notifyListeners();
  }
  clearControllers(){
    // oldPasswordController.text = "";
    // newPasswordContoller.text = "";
    // reEnterNewPassController.text = "";
    oldPasswordController.clear();
    newPasswordContoller.clear();
    reEnterNewPassController.clear();
    log("controller cleared");

    // notifyListeners();
  }
  Future<void> changePassword() async {
    final token = sp?.getString(LocalConfig.token);
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    final oldpasswordValue = oldPasswordController.text;
    final newPasswordValue = newPasswordContoller.text;

    final prefs = await SharedPreferences.getInstance();
    final bool? isBiomatric = prefs.getBool(BiometricConfig.isBiometricEnabled);
    final AuthRepository authRepo = AuthRepository();
    setLoading(true);




    log("$oldpasswordValue $newPasswordValue");
Map<String, dynamic> data = {
  "old_password": oldpasswordValue, "new_password": newPasswordValue
};

    final response = await authRepo.ChangePasswordApi(data,headers);
    log("response in change password provider : ${response?.status} and status text is : ${response?.message}");
    // final jsonResponse = jsonDecode(response.);
    if (response?.status&& response?.message == "Password has been changed successfully") {
      setLoading(false);
      Utils.greenToastMessage(response?.message ?? "Password Succussfully Changed");
      clearControllers();
      Navigator.popAndPushNamed(NavigatorService.navigatorKey.currentContext!, AppRoutes.dashboard);
    } else {
      // Show error dialog
      Utils.toastMessage(response?.message ?? "Error Changing Password");
      setLoading(false);
      // _showErrorDialog(context, "Else Login Failed", response.message);
    }
    setLoading(false);

    notifyListeners();

  }

}