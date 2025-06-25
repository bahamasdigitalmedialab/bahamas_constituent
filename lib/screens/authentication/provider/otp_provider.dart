import 'dart:async';
import 'dart:developer';

import 'package:bahamas_constituent/screens/authentication/provider/authentication_provider.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';

import '../../../data/services/api/api_constants.dart';
import '../../../data/services/repository/auth_repo.dart';

class OtpProvider extends ChangeNotifier {
  final authprovider = Provider.of<AuthenticationProvider>(NavigatorService.navigatorKey.currentContext!, listen: false);

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(bool value){
    _isLoading = value;
    notifyListeners();
  }



  final TextEditingController otpController = TextEditingController();



  Map<String, String> headers = {
    "Content-Type": "application/json",
    "Authorization": 'Bearer ' ?? "",
    "Connection": "Keep-Alive",
    "Keep-Alive": "timeout=5, max=1000",
  };
  int _sendOTPCount = 60;
  bool isTimerVisible = true;
  Timer? _timer;
  void stopTimer() {
    _timer?.cancel();
    notifyListeners();
  }
  void initTimer() {
    isTimerVisible = true; // Make the timer visible when starting the timer
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_sendOTPCount > 0) {
        _sendOTPCount--;
        notifyListeners(); // Notify listeners after a second has passed
      } else {
        stopTimer();
        isTimerVisible = false; // Hide the timer once it reaches 0
        notifyListeners();
      }
    });
    notifyListeners(); // Notify listeners when the timer starts
  }
  void resetTimer() {
    // Reset the OTP countdown and reinitialize the timer
    _sendOTPCount = 60;

    isTimerVisible = true; // Make the timer visible again when reset
    initTimer();
    notifyListeners();
  }
  String userForValue = "SignUp";
  Future<void> resendOTP() async {
    if (_sendOTPCount <= 0) {
      resetTimer();
      sendOtp();

    }
  }

  Future<Future<Object?>> sendOtp() async {
    final AuthRepository authRepo = AuthRepository();
    // final url = BhamasaApiConstant.sendOtpApi;
// final email = emailController.text;
  setLoading(true);
    final useFor = userForValue;
    final email = authprovider.emailController.text;
    final Map<String, dynamic>data = {
      "email" :authprovider.emailController.text,
      "use_for" : "SignUp", // ForgetPassword, Update Email, SignUp
    };
    log("use for value in send otp $userForValue $email");



    final response = await authRepo.SendOtpApi(data, headers);
    log("response code is ${response?.status.toString()}");
    if (response?.status) {
      setLoading(false);
      log("sentotp code ${response?.message}");
      return Navigator.pushNamed(
        NavigatorService.navigatorKey.currentContext!,
        AppRoutes.otpVerification,
      );
      // return OtpResponse.fromJson(jsonDecode(response.message));
    } else {
      CustomSnackbar.redShowSnackBar("Error", response?.message ?? "N/a");
      // return null ;
      setLoading(false);

      throw Exception("Failed to login");
    }

  }
  Future<void> verifyOtp(String otp , {String }) async {
    setLoading(true);
    final url = BhamasaApiConstant.verifyOtpApi;
    // final otp = int.parse(otpController.text);
    final email = authprovider.emailController.text;
    final useFor = userForValue;

    log("use for value in verify otp $userForValue");

    final AuthRepository authRepo = AuthRepository();

    log("this is controller stored otp ==> $otp");

    final response = await authRepo.VerifyOtpApi({
      "email" :email,
      "use_for" : "SignUp", // ForgetPassword, Update Email, SignUp
      "otp" : otp  // type should be number only

    }, headers);
    log("response code is ${response?.status.toString()}");

    if (response?.status) {
      log("verify otp code ${response?.message}");
setLoading(false);
      if (userForValue == "ForgetPassword") {
        Navigator.pushNamedAndRemoveUntil(
          NavigatorService.navigatorKey.currentContext!,
          AppRoutes.setPassword,
              (route) => false,
        );
      } else if (userForValue == "SignUp") {
        // ✅ Call signup function here
        // final authProvider = Provider.of<AuthenticationProvider>(navKey.currentContext!, listen: false);
        Navigator.pushNamedAndRemoveUntil(
          NavigatorService.navigatorKey.currentContext!,
          AppRoutes.setPassword,
              (route) => false,
        );
      }
      else {
        // Default case, e.g., login
        Navigator.pushNamedAndRemoveUntil(
          NavigatorService.navigatorKey.currentContext!,
          AppRoutes.dashboard,
              (route) => false,
        );
      }
    } else {
      throw Exception("Failed to verify OTP");
    }
    setLoading(false);
    notifyListeners();
  }
}