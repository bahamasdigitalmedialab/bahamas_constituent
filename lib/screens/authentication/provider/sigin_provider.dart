import 'dart:developer';
import 'package:bahamas_constituent/data/services/repository/auth_repo.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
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
  Future<void> saveUserToFirestore(UserModel user, String fcmToken) async {
    // log("save to firestore called");
    // log("this is instance ${FirebaseFirestore.instance.collection('users')}");
    FirebaseFirestore.instance.collection('users').doc(user.id).set({
      'uid': user.id,
      'name': user.name,
      'email': user.email,
      'image': user.image,
      'type': user.type,
      'fcmToken': fcmToken,
      'isOnline': false,
      'lastActive': FieldValue.serverTimestamp(),
    });
  }
  cleanLoginCred(){
    emailController.clear();
    passwordController.clear();
    notifyListeners();
  }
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
   final value1 =  sp?.getBool(LocalConfig.isRememberMeChecked);
    log("this is value $value1");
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
prefs.setBool(LocalConfig.isRememberMeChecked, false);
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
    bool? isremember = sp?.getBool(LocalConfig.isRememberMeChecked);
    final fcmtoken = sp?.getString(LocalConfig.fcmToken) ?? "";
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
        final User = UserModel.fromJson(response?.body['user']);
        log("this is User Data ${User.name}");
        sp?.putString(LocalConfig.token, token);
       Utils.greenToastMessage("SuccessFully LoggedIn");
        await saveUserToFirestore(User, fcmtoken).then((value) {
  Navigator.pushNamedAndRemoveUntil(NavigatorService.navigatorKey.currentContext!, AppRoutes.dashboard, (route) => false,);
        },);
        if(isremember == true){
          log("remember me saved");
          sp?.putString(LocalConfig.rememberEmail, email);
          sp?.putString(LocalConfig.rememberPassword, password);
        }
        cleanLoginCred();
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


class UserModel {
  // final String uhid;
  final String name;
  final String email;
  final String type;
  final String id;
  final String image;
  final List<String> roles;
  final String approveStatus;
  final String constituencyId;
  final String password;



  UserModel({
    // required this.uhid,
    required this.name,
    required this.email,
    required this.type,
    required this.id,
    required this.image,
    required this.roles,
    required this.approveStatus,
    required this.constituencyId,
    required this.password,

  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    var roleList = json['roles'] as List;
    List<String> roles = roleList.map((item) => item.toString()).toList();
    return UserModel(
      // uhid: json['uhid'],
      name: json['name'],
      email: json['email'],
      type: json['type'],
      roles: roles,
      approveStatus: json['approve_status'],
      image: json['image'] ?? "",
      constituencyId: json['constituency_id'],
      id: json['_id'],
      password: json['password'],

    );
  }

  Map<String, dynamic> toJson() {
    return {
      // 'uhid': uhid,
      'name': name,
      'email': email,
      'type': type,
      'roles': roles,
      'image': image,
      'approve_status': approveStatus,
      'constituency_id': constituencyId,
      '_id': id,
      'password': password,

    };
  }
}