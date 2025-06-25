import 'dart:async';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../data/services/repository/auth_repo.dart';
import '../../../utils/others/others.dart';
import '../../../utils/routes/navigator_service.dart';
import '../../../utils/routes/routes.dart';
import '../../../utils/widgets/custom_snackbar.dart';

class AuthenticationProvider extends ChangeNotifier {
  bool tcPP = false;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  String _constituencyId = "";
  String get constituencyId => _constituencyId;
  setConstituencyId(String value){
    _constituencyId = value;
  }

  bool isRegister = false;
  void updateIsRegister(bool register) {
    isRegister = register;
    notifyListeners();
  }

  bool isPasswordObscured = true;
  void togglePasswordVisibility() {
    isPasswordObscured = !isPasswordObscured;
    notifyListeners();
  }

  bool isConfirmPasswordObscured = true;
  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordObscured = !isConfirmPasswordObscured;
    notifyListeners();
  }

  void agreeTermsCPP() {
    tcPP = !tcPP;
    _isTermsConditionsChecked= true;
    log("tcPP:$tcPP");
    notifyListeners();
  }

  Timer? _timer;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  int _sendOTPCount = 60;
  int get sendOTPCount => _sendOTPCount;

  bool isTimerVisible = true;
  String getSendOTPCount() {
    return '${_sendOTPCount.toString().padLeft(1 , '0')}s';
  }

  void initTimer() {
    isTimerVisible = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_sendOTPCount > 0) {
        _sendOTPCount = _sendOTPCount - 1;
        // _sendOTPCount--;
        notifyListeners();
      } else {
        stopTimer();
        isTimerVisible = false;
        notifyListeners();
      }
    });
    notifyListeners();
  }

  void stopTimer() {
    _timer?.cancel();
  }

  void resetTimer() {
    _sendOTPCount = 60;
    isTimerVisible = true;
    initTimer();
    notifyListeners();
  }

  Future<void> resendOTP() async {
    if (_sendOTPCount <= 0) {
      resetTimer();
    }
  }
  final _myRepo = AuthRepository();

  Map<String, String> headers = {
    "Content-Type": "application/json",
    "Authorization": 'Bearer ' ?? "",
    "Connection": "Keep-Alive",
    "Keep-Alive": "timeout=5, max=1000",
  };
  // final TextEditingController nameController = TextEditingController();
  // final TextEditingController banknameController = TextEditingController();
  // final TextEditingController dobController = TextEditingController();
  // final TextEditingController emailController = TextEditingController();
  // final TextEditingController phoneController = TextEditingController();

  bool _isTermsConditionsChecked = false;
  bool get isTermsConditionsChecked => _isTermsConditionsChecked;
  void toggleTermsConditions() {
    _isTermsConditionsChecked = !_isTermsConditionsChecked;
    notifyListeners();
  }
  void disposeControllers() {
    emailController.dispose();
    notifyListeners();
  }
  bool isLoading = false;
  void setLoading(bool status) {
    isLoading = status;
    notifyListeners();
  }
  String hideEmail( String email ,{int visibleChars = 2}) {
    // Split email into local-part and domain
    // final email = "devesh31@yopmail.com";
    final parts = email.split('@');
    if (parts.length != 2) return email; // Invalid email

    final localPart = parts[0];
    final domain = parts[1];

    // Determine how much to show
    final shownPart = localPart.length > visibleChars
        ? localPart.substring(0, visibleChars)
        : localPart;

    // Replace the rest with stars
    final hiddenPartLength = localPart.length - shownPart.length;
    final hiddenPart = '*' * hiddenPartLength;

    return '$shownPart$hiddenPart@$domain';
  }



  bool isPasswordVisible = false;

  bool isConfirmPasswordVisible = false;

  void changePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }

  void changeConfirmPasswordVisibility() {
    isConfirmPasswordVisible = !isConfirmPasswordVisible;
    notifyListeners();
  }

  SignUpProvider() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      emailController.addListener(_updateButtonState);
      nameController.addListener(_updateButtonState);
      passwordController.addListener(_updateButtonState);
      confirmPasswordController.addListener(_updateButtonState);

    });
  }

  void _updateButtonState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      notifyListeners();
    });
  }

  @override
  void dispose() {
    emailController.removeListener(_updateButtonState);
    nameController.removeListener(_updateButtonState);
    passwordController.removeListener(_updateButtonState);
    confirmPasswordController.removeListener(_updateButtonState);
    super.dispose();
  }

  // Validate the password fields
  bool validatePasswords() {
    log("_password  ${passwordController.text}");
    log("_confirmPassword  ${confirmPasswordController.text}");
    // Example validation: check if both passwords match
    if (passwordController.text.isEmpty || confirmPasswordController.text.isEmpty) {
      return false; // Fields cannot be empty
    }
    if (passwordController.text != confirmPasswordController.text) {
      return false; // Passwords do not match
    }
    if (passwordController.text.length < 8) {
      return false; // Password must be at least 8 characters long
    }
    // if (!_password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
    //   return false; // Password must contain at least one special character
    // }
    return true; // Passwords are valid
  }



  verifyOtp(context, String verificationId, String otp, bool isSignUp, bool isForgot, bool isLogin) async {

  }




  Future<void> signUp(BuildContext context) async {

    // if (nameController.text.isEmpty) {
    //   CustomSnackbar.redShowSnackBar("", "Please write Name");
    //   return;
    // }
    // else if (!isEmailValid(emailController.text)) {
    //   CustomSnackbar.redShowSnackBar("", "Please write a valid email");
    //   return;
    // }
    // else if (emailController.text.isEmpty) {
    //   CustomSnackbar.redShowSnackBar("", "Please write Email Address");
    //   return;
    // }
    //
    // else if (isTermsConditionsChecked==false  ) {
    //   CustomSnackbar.redShowSnackBar("", "Please Check Terms and Condition");
    //   return;
    //
    // }

    try {
      setLoading(true);
      await _myRepo.SignupApi({
        "loginType" : "Phone",

        "password": passwordController.text,
        "name": nameController.text,
        "email": emailController.text

      }, headers).then((value) {
        setLoading(false);
        if (value!.message == "OTP sent successfully to your mobile number") {
          Navigator.pushNamed(NavigatorService.navigatorKey.currentContext!, AppRoutes.otpVerification, arguments: {"isForgot": false} );
        }
      }).onError((error, stackTrace) {
        setLoading(false);
        if (kDebugMode) {
          print(error.toString());
        }
      });
    } on Exception catch (e) {
      log("Errorrororo >> ${e.toString()}");
    }
  }
  Future<void> restpasswordApi(BuildContext context) async {
    try {
      isLoading = true;
      await _myRepo.ResetPasswordApi({



        "loginType":"Phone",


        "password": passwordController.text,
      }, headers)
          .then((value) async {
        if (value!.message == "Your password has been changed successfully") {
          Navigator.pushNamedAndRemoveUntil(context, AppRoutes.accountSuccessfully, (route) => false);


        }

        isLoading = false;
      }).onError((error, stackTrace) {
        isLoading = false;
        if (kDebugMode) {
          print(error.toString());
        }
      });
    } on Exception catch (e) {
      log("Errorrororo >> ${e.toString()}");
    }
  }




// Function to validate image file types
  bool _isValidImage(String path) {
    final validExtensions = [
      'jpg',
      'jpeg',
      'png',
    ];
    final extension = path.split('.').last.toLowerCase();
    return validExtensions.contains(extension);
  }
}
