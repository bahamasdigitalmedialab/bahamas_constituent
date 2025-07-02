import 'dart:developer';
import 'package:bahamas_constituent/data/services/repository/auth_repo.dart';
import '../../../utils/app_imports.dart';


class LoginProvider extends ChangeNotifier{
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isLoading = false;
  bool isLoggedIn = false;
  void setLoading(bool status) {
    isLoading = status;
    notifyListeners();
  }
  void setLoggedIn(bool status) {
    isLoggedIn = status;
    notifyListeners();
  }

// handles password visibility
  bool isPasswordVisible = false;
  bool isPasswordObscured = true;


  void togglePasswordVisibility() {
    isPasswordObscured = !isPasswordObscured;
    notifyListeners();
  }
  bool tcPP = false;
  void agreeTermsCPP() {
    tcPP = !tcPP;
    log("tcPP:$tcPP");
    notifyListeners();
  }
  bool? isremembered = false;

  bool? isRememberMeChecked = sp?.getBool(LocalConfig.isRememberMeChecked);
  void toggleRememberMe(bool value) {
    sp?.putBool(LocalConfig.isRememberMeChecked, value);
    notifyListeners();
  }
  late List<String> _userRoles = [];

  List<String> get userRoles => _userRoles;
  setUserRoles(List<String> value){
    _userRoles = value;
    notifyListeners();
  }
//Set remember me Credentials
  Future<void> rememberCred() async {
    final prefs = await SharedPreferences.getInstance();
    final email = emailController.text;
    final password = passwordController.text;
    await prefs.setString(LocalConfig.rememberEmail,email);
    await prefs.setString(LocalConfig.rememberPassword,password);
  }
  //Clear Remember me Credentials
  Future<void> clearRememberCred() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(LocalConfig.rememberEmail,"");
    await prefs.setString(LocalConfig.rememberPassword,"");
  }
  //get stored Remember me Credentials
  Future<void> getRememberCred() async {
    final prefs = await SharedPreferences.getInstance();
    // final email = emailController.text;
    // final password = passwordController.text;
    log("this is remember email ${prefs.getString(LocalConfig.rememberEmail)}");
    log("this is remember password ${prefs.getString(LocalConfig.rememberPassword)}");

  }
  platformType() {
    if(Platform.isAndroid){
      return "android";
    }else if(Platform.isIOS){
      return "ios";
    }
}
  Future<void> login(BuildContext context) async {

    final email = emailController.text;
    final password = passwordController.text;
    final fcmToken = sp?.getString(LocalConfig.fcmToken);
  final plateform = platformType();
    final authRepo = AuthRepository();
log("this is device type : $plateform");
    setLoading(true);
    final Map<String, dynamic> data = {
      "email" : email,
      "password" : password,
      "device_token" : fcmToken,
      "device_type" : plateform

    };

    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Connection": "Keep-Alive",
    };

      final response = await authRepo.signInApi(data, headers);
    final token = response?.token ?? "";

    log("this is login Token ==>  $token and this is message ${response?.message} and statustext ${response?.statusText}");

      if(response?.message == "Welcome! Login Successfully"){
        setLoading(false);
        sp?.putString(LocalConfig.token, token);
       Utils.greenToastMessage("SuccessFully LoggedIn");
        Navigator.pushNamedAndRemoveUntil(NavigatorService.navigatorKey.currentContext!, AppRoutes.dashboard, (route) => false,);
        notifyListeners();
      }
      else {
        setLoading(false);
        Utils.toastMessage(response?.message ?? "Failed to Login");
        notifyListeners();

      }
      notifyListeners();
  }
  void _showErrorDialog(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: Navigator.of(context).pop,
            child: const Text("OK"),
          )
        ],
      ),
    );
  }
}