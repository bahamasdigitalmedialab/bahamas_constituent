import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:bahamas_constituent/comman/contituency/consituency_provider.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';
import '../../../components/Bahamas_modal.dart';
import '../../../data/services/repository/auth_repo.dart';
import '../../../utils/app_imports.dart' as http;
import '../../issues/provider/issue_provider.dart';


class AuthenticationProvider extends ChangeNotifier {
  bool tcPP = false;

  TextEditingController nameController = TextEditingController();
  final emailController = TextEditingController();
  final pinCodeController = TextEditingController();
  final otpController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final uploadImageController = TextEditingController();
  final constituencyController = TextEditingController();
  // Map<String, String> headers = {
  //   "Content-Type": "application/json",
  //   "Authorization": 'Bearer ' ?? "",
  //   "Connection": "Keep-Alive",
  //   "Keep-Alive": "timeout=5, max=1000",
  // };
  // final authRepo = AuthRepository();
  String uploadedImageUrl = "";
  clearController(){
    nameController.clear();
    emailController.clear();
    otpController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    uploadImageController.clear();
    pinCodeController.clear();
    imageFile?.path == '';
    // uploadImagePath == null;
    clearUploadedImage();
    constituencyController.clear();
    tcPP = false;
    notifyListeners();
  }
  clearPasswordController(){
    passwordController.clear();
    confirmPasswordController.clear();
    notifyListeners();
  }
  // String? get uploadedImageUrl => uploadedImageUrl;

  clearUploadedImage() async {
    uploadImagePath == null;
    if (uploadImagePath != null) {
      final file = File(uploadImagePath!.path);
      if (await file.exists()) {
    await file.delete();
    }
    uploadImagePath = null;
    }
    // notifyListeners();
    log("this is path ${uploadImagePath?.path}");
  }

  File? imageFile;
  setImageFile(File file ){
    imageFile = file;
    notifyListeners();
  }
  XFile? uploadImagePath;
  String uploadImageUrl = "";
  setimageUrl(String value){
    uploadImageUrl = value;
    log("Image Uploaded url $uploadImageUrl");
    notifyListeners();
  }
  Future<void> pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    // final eventRepo = EventRepository();
    if (pickedFile != null) {
      final file = File(pickedFile.path);
      uploadImagePath = pickedFile;

      log("📷 Selected file: $file");
      log("📂 File path: ${file.path}");

      // setState(() {
      //   _imageFile = file;
      // });


      // Call the repository to upload the image

      ThreadResponse response = await uploadImage(file);
      response= response;
      if(response.status == "true"){
        setImageFile(file);
        log("file uploaded successfully");
      }
      // Print full response for debugging
      setImageFile(file);

      log("✅ Status: ${response.status}");
      log("📝 Message: ${response.statusText}");
      notifyListeners();
    } else {
      log('⚠️ No image selected.');
    }
    notifyListeners();

  }
  Future<ThreadResponse> uploadImage(File imageFile) async {
    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse(BhamasaApiConstant.uploadImage),
      );

      // Add headers
      request.headers.addAll({
        "Content-Type": "multipart/form-data",
        "Connection": "Keep-Alive",
      });

      // Add the image file
      request.files.add(await http.MultipartFile.fromPath(
        'file', // should match API's expected field name
        imageFile.path,
      ));

      // Add the 'type' field (if needed)
      request.fields['type'] = 'image';

      // Send request
      final response = await request.send();
      final responseData = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        final jsonRes = json.decode(responseData);

        // ✅ Extract image URL from result array
        final String? imageUrl = (jsonRes['result'] as List).isNotEmpty
            ? jsonRes['result'][0]
            : null;
        log("this is log ${response.statusCode.toString() } $imageUrl");
        if (jsonRes['status'] == true && imageUrl != null) {
          // ✅ Update the provider with the uploaded image URL
          // context.read<AuthenticationProvider>().setUploadedImageUrl(imageUrl);
          sp?.putString(LocalConfig.uploadedImage, imageUrl);
          setimageUrl(imageUrl);
// authProvider.setUploadedImageUrl(imageUrl);
          return ThreadResponse.fromJson({
            'status': true,
            'message': jsonRes['message'] ?? 'Image updated successfully',
          });
        } else {
          return ThreadResponse.fromJson({
            'status': false,
            'message': jsonRes['message'] ?? 'Image upload failed',
          });
        }
      } else {
        final jsonRes = json.decode(responseData);
        return ThreadResponse.fromJson({
          'status': false,
          'message': jsonRes['message'] ?? 'Image update failed',
        });
      }
    } catch (e) {
      return ThreadResponse.fromJson({
        'status': false,
        'message': 'Network error: $e',
      });
    }
  }


  Future<void> setUploadedImageUrl(String url) async {

    // sp?.setString(LocalConfig.uploadGovernmentID, LocalConfig.uploadGovernmentID,);
    sp?.putString(LocalConfig.uploadGovernmentID, LocalConfig.uploadGovernmentID,);
    uploadedImageUrl = url;
    notifyListeners();
    log("this is setUploadedImageUrl $uploadedImageUrl");
  }
  String userForValue = "SignUp";
  void setUseForValue(String UseForValue) {
    userForValue = UseForValue;
    notifyListeners();
  }
  //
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

  bool isLoading = false;
  bool isLoggedIn = false;

  void setLoading(bool status) {
    isLoading = status;
    notifyListeners();
  }
  bool isButtonLoading = false;

  void setButtonLoading(bool status) {
    isButtonLoading = status;
    notifyListeners();
  }


  void setLoggedIn(bool status) {
    isLoggedIn = status;
    notifyListeners();
  }

  bool isRegister = true;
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
    log("tcPP:$tcPP");
    notifyListeners();
  }


  Timer? _timer;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String getSendOTPCount() {
    return '${_sendOTPCount.toString().padLeft(2, '0')}s';
  }
  int get sendOTPCount => _sendOTPCount;
  bool isTimerVisible = true;
  void initTimer()async {
    stopTimer();
    _sendOTPCount = 60;
    isTimerVisible = true; // Make the timer visible when starting the timer
    _timer =   Timer.periodic(const Duration(seconds: 1), (timer) async{
      print(timer.tick);
      if (_sendOTPCount > 0) {
        _sendOTPCount = _sendOTPCount -  1;
        log("this is remaining time $_sendOTPCount");
        notifyListeners(); // Notify listeners after a second has passed
      } else {
        stopTimer();
        // _timer?.cancel();
        isTimerVisible = false; // Hide the timer once it reaches 0
        notifyListeners();
      }
    });
    notifyListeners(); // Notify listeners when the timer starts
  }
  void stopTimer() {
    _timer?.cancel();
    notifyListeners();
  }
  int _sendOTPCount = 60;
  void resetTimer() {
    // Reset the OTP countdown and reinitialize the timer
    _sendOTPCount = 60;
    isTimerVisible = true; // Make the timer visible again when reset
    initTimer();
    notifyListeners();
  }
  // Future<void> sendOtp(String email, String useFor) async {
  //   final url = BhamasaApiConstant.sendOtpApi;
  //   final AuthRepository authRepo = AuthRepository();
  //
  //   log('Send otp Called');
  //   try {
  //     final response = await authRepo.sendOtp(email, useFor);
  //
  //     if (response.status) {
  //
  //       await Navigator.pushNamed(navKey.currentContext!, '/otpVerification');
  //
  //
  //
  //
  //     } else {
  //       // Show error dialog
  //       CustomSnackbar.redShowSnackBar("Error", response.message);
  //
  //       // _showErrorDialog(context, "Else Login Failed", response.message);
  //     }
  //
  //   } on SocketException {
  //     Utils.toastMessage("No Internet connection");
  //     throw FetchDataException('No Internet connection');
  //   } catch (e) {
  //     print("Error in sendOtp >>>>>>>> ${e.toString()}");
  //     return;
  //   }finally {
  //
  //   }
  // }
  Future<void> resendOTP(String useFor, String email) async {
    if (_sendOTPCount <= 0) {
      resetTimer();
      reSendOtp(useFor, email);

    }
  }
//   Future<void> reSendOtp() async {
//     final AuthRepository authRepo = AuthRepository();
//     // final url = BhamasaApiConstant.sendOtpApi;
//     setLoading(true);
// // final email = emailController.text;
//     final useFor = userForValue;
//     final email = emailController.text;
//
//     // final email = "devesh.prajapat@inventcolab.com";
// // final useFor = 'SignUp';
//     log("use for value in send otp $userForValue $email");
//
//
//
//     final response = await authRepo.SendOtpApi(email, useFor);
//     log("response code is ${response?.status}");
//     if (response?.status) {
//       log("sentotp code ${response?.message}");
//       setLoading(false);
//       Utils.greenToastMessage("OTP has been Send Again Successfully");
//       // return Navigator.popAndPushNamed(
//       //   navKey.currentContext!,
//       //   AppRoutes.otpVerification,
//       // );
//       // return OtpResponse.fromJson(jsonDecode(response.message));
//     } else {
//       CustomSnackbar.redShowSnackBar("Error", response!.message ?? "");
//       // return null ;
//       setLoading(false);
//       notifyListeners();
//       throw Exception("Failed to login");
//
//     }
//   }
  Future<void> reSendOtp(String useFor, String email) async {
    final AuthRepository authRepo = AuthRepository();
    // final url = BhamasaApiConstant.sendOtpApi;
    setLoading(true);
// final email = emailController.text;
//     final useForValue = useFor;
//     final email = emailController.text;
    final Map<String, dynamic> data = {
      "email" : email,
      "use_for" : useFor,
    };

    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Connection": "Keep-Alive",
    };
    // final email = "devesh.prajapat@inventcolab.com";
// final useFor = 'SignUp';
    log("use for value in send otp $userForValue $email");



    final response = await authRepo.SendOtpApi(data, headers);
    log("response code is ${response?.status}");
    if (response?.status) {
      setLoading(false);
      otpController.clear();
      log("sentotp code ${response?.message}");
      Utils.greenToastMessage("OTP has been sent successfully");
      return response?.status;
      // return Navigator.popAndPushNamed(
      //   NavigatorService.navigatorKey.currentContext!,
      //   AppRoutes.otpVerification,
      // );
      // return OtpResponse.fromJson(jsonDecode(response.message));
    } else {
      CustomSnackbar.redShowSnackBar("Error", response?.message ?? "");
      // return null ;
      setLoading(false);
      notifyListeners();
      throw Exception("Failed to login");

    }

  }
  Future<void> sendOtp(String useFor) async {
    final AuthRepository authRepo = AuthRepository();
    // final url = BhamasaApiConstant.sendOtpApi;
    setLoading(true);
// final email = emailController.text;
    final useForValue = useFor;
    final email = emailController.text;
    final Map<String, dynamic> data = {
      "email" : email,
      "use_for" : useForValue,
    };

    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Connection": "Keep-Alive",
    };
    // final email = "devesh.prajapat@inventcolab.com";
// final useFor = 'SignUp';
    log("use for value in send otp $userForValue $email");



    final response = await authRepo.SendOtpApi(data, headers);
    log("response code is ${response?.status}");
    if (response?.status) {
      setLoading(false);
      otpController.clear();
      log("sentotp code ${response?.message}");
      Utils.greenToastMessage("OTP has been sent successfully");
      return response?.status;
      // return Navigator.popAndPushNamed(
      //   NavigatorService.navigatorKey.currentContext!,
      //   AppRoutes.otpVerification,
      // );
      // return OtpResponse.fromJson(jsonDecode(response.message));
    } else {
      CustomSnackbar.redShowSnackBar("Error", response?.message ?? "");
      // return null ;
      setLoading(false);
      notifyListeners();
      throw Exception("Failed to login");

    }

  }
  Future<void> signUp() async {
    otpController.clear();
    final constituencyid = sp?.getString(LocalConfig.selectConstituency);
    final prefs = await SharedPreferences.getInstance();
    // final bool? isBiomatric = prefs.getBool(BiometricConfig.isBiometricEnabled);
    final AuthRepository authRepo = AuthRepository();
    final constPro = Provider.of<ConstituencyProvider>(NavigatorService.navigatorKey.currentContext!, listen: false);
    constPro.
    setLoading(true);
    notifyListeners();
    final name = nameController.text;
    final email = emailController.text;
    final state =constPro.stateId;
    final city ="1";
    final country =constPro.countryId;
    final image = uploadImageController.text;
    final password = passwordController.text;

    final Map<String, dynamic>data = {
      "name": name,
      "email": email,
      "constituency_id": constituencyid,
      "government_image": uploadImageUrl,
     "state" :constPro.stateId,
     "city" :"1",
     "country" :constPro.countryId,
      "password": password,
      "pincode" : pinCodeController.text
    };
    try {
      log("$email $password");
      final response = await authRepo.signUp(data);
      if (response.status) {
        log("sign up else status ${response.status}");
        log("${response.token} in login provider");
        // sp?.putString(LocalConfig.token, response.token ?? "");
        sp?.putString(LocalConfig.token, "SignIn");
        // sp?.putString(LocalConfig.rememberEmail, email);
        // sp?.putString(LocalConfig.rememberPassword, password);
        // Navigator.popAndPushNamed(navKey.currentContext!, AppRoutes.signin);
        clearController();
        setLoading(false);
        notifyListeners();
        await Navigator.pushNamed(
          NavigatorService.navigatorKey.currentContext!,
          AppRoutes.accountSuccessfully,

        );
        return;
      } else {
        // Show error dialog
        log("sign up else status ${response.status}");
        CustomSnackbar.redShowSnackBar("Error", response.message);

        // _showErrorDialog(context, "Else Login Failed", response.message);
      }
    } catch (e) {
      CustomSnackbar.redShowSnackBar("Catch Error", e.toString());
      // _showErrorDialog(context, "Catch Error", e.toString());
    } finally {
      setLoading(false);
      notifyListeners();
      clearController();

    }
  }
  Future<void> verifyOtp() async {
    final url = BhamasaApiConstant.verifyOtpApi;
    final otp = int.parse(otpController.text);
    final email = emailController.text;
    final useFor = userForValue;
    setLoading(true);
    log("use for value in verify otp $userForValue");
    final AuthRepository authRepo = AuthRepository();
    log("this is controller stored otp ==> $otp");
    final Map<String, dynamic> data = {
      "email" : email,
      "use_for" : useFor,
    };

    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Connection": "Keep-Alive",
    };
    final response = await authRepo.verifyOtpApi(data, headers,);
    log("response code is ${response?.status}");

    if (response?.status) {
      log("verify otp code ${response?.message}");
      setLoading(false);

      if (userForValue == "ForgetPassword") {
        setLoading(true);

        Navigator.popAndPushNamed(
          NavigatorService.navigatorKey.currentContext!,
          AppRoutes.setPassword,

        );
      }
      else if (userForValue == "SignUp") {
        setLoading(true);

        final authProvider = Provider.of<AuthenticationProvider>(NavigatorService.navigatorKey.currentContext!, listen: false);
        // await signUp();
        Navigator.popAndPushNamed(
          NavigatorService.navigatorKey.currentContext!,
          AppRoutes.setPassword,

        );

      }
      else {
        setLoading(false);

        // Default case, e.g., login
        Navigator.pushNamedAndRemoveUntil(
         NavigatorService.navigatorKey.currentContext!,
          AppRoutes.dashboard,
              (route) => false,
        );
      }
    } else {
      setLoading(false);
      Utils.toastMessage(response?.message ?? "Invalid OTP");
      throw Exception("Failed to verify OTP");
    }
  }
  //Login Provider
  //Set remember me Credentials
  // Future<void> rememberCred() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final email = emailController.text;
  //   final password = passwordController.text;
  //   await prefs.setString(LocalConfig.rememberEmail,email);
  //   await prefs.setString(LocalConfig.rememberPassword,password);
  // }
  // //Clear Remember me Credentials
  // Future<void> clearRememberCred() async {
  //   final prefs = await SharedPreferences.getInstance();
  //
  //   await prefs.setString(LocalConfig.rememberEmail,"");
  //   await prefs.setString(LocalConfig.rememberPassword,"");
  // }
  // //get stored Remember me Credentials
  // Future<void> getRememberCred() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   // final email = emailController.text;
  //   // final password = passwordController.text;
  //   log("this is remember email ${prefs.getString(LocalConfig.rememberEmail)}");
  //   log("this is remember password ${prefs.getString(LocalConfig.rememberPassword)}");
  //
  // }
  // // Set/Change Password
  Future<void> setPassword(String emailId) async {
    setButtonLoading(true);
    final prefs = await SharedPreferences.getInstance();
    // final bool? isBiomatric = prefs.getBool(BiometricConfig.isBiometricEnabled);
    final AuthRepository authRepo = AuthRepository();
    // notifyListeners();
    final email = emailId;
    final password = passwordController.text;
    final Map<String,dynamic> data = {
      "email" : email,
      "password" : password
    };
    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Connection": "Keep-Alive",
    };
      log("$email $password");
      final response = await authRepo.ResetPasswordApi(data, headers);
      log("this is log ${response?.status} and ${response?.message}");
      if (response?.status) {
        setButtonLoading(false);
        showDialog(
          context: NavigatorService.navigatorKey.currentContext!,
          barrierDismissible: false,
          builder: (context) => BahamasModal(
            // isCloseBtn: false,
            // popFunction:clearController(),
            isCloseBtn: false,
            topColor: AppColors.green,
            imageUrl: "image",
            title: 'Successfully Changed',
            message:
            'Your password has been successfully changed!',
            buttonText: 'Back to Login',
            onButtonPressed: () {
              // passwordController.clear();
              // confirmPasswordController.clear();
              Navigator.pushNamedAndRemoveUntil(context, AppRoutes.signin,(route) => false,).then((value) =>      clearController(),);
            },
          ),
        );
        notifyListeners();
        // (isRegister) {
        //   Navigator.popAndPushNamed(
        //    NavigatorService.navigatorKey.currentContext!,
        //     AppRoutes.accountSuccessfully,
        //
        //   );
        // } else
        // {
        // }
        // await Navigator.pushNamedAndRemoveUntil(
        //   navKey.currentContext!,
        //   AppRoutes.dashboard,
        //       (route) => false,
        // );
        return;
      } else {
        setButtonLoading(false);
        // Show error dialog
        CustomSnackbar.redShowSnackBar("Error", response?.message ?? "error");
        // _showErrorDialog(context, "Else Login Failed", response.message);
      }
notifyListeners();
      // CustomSnackbar.redShowSnackBar("Catch Error", e.toString());
      // _showErrorDialog(context, "Catch Error", e.toString());

  }
//login
//   Future<void> login() async {
//     final prefs = await SharedPreferences.getInstance();
//     // final bool? isBiomatric = prefs.getBool(BiometricConfig.isBiometricEnabled);
//     final AuthRepository authRepo = AuthRepository();
//     setLoading(true);
//     notifyListeners();
//
//     final email = emailController.text;
//     final password = passwordController.text;
//
//     try {
//       log("$email $password");
//       final response = await authRepo.login(email,password);
//
//       if (response.status) {
//         log("${response.token} in login provider");
//         sp?.putString(LocalConfig.token, response.token ?? "");
//         sp?.putString(LocalConfig.rememberEmail, email);
//         sp?.putString(LocalConfig.rememberPassword, password);
//         setLoading(false);
//         notifyListeners();
//         log("account approve status is ${response.user?.approveStatus == "pending"}");
//         if(response.user?.approveStatus == "pending"){
//           Utils.snackBar("Your Account Approval status is Pending", navKey.currentContext!);
//
//           // CustomSnackbar.redShowSnackBar("Account Approval", "Your Account Approval status is Pending");
//         }else if(response.user?.approveStatus == "deny"){
//           // CustomSnackbar.redShowSnackBar("Account Approval", "Your Account Approval is Denied");
//           Utils.snackBar("Your Account Approval is Denied", navKey.currentContext!);
//
//
//         }else if(response.user?.approveStatus == "approve"){
//           Utils.snackBar("Your Account is Approved", navKey.currentContext!);
//
//           // CustomSnackbar.redShowSnackBar("Account Approval", "Your Account is Approved");
//
//           // await Navigator.pushNamedAndRemoveUntil(
//           //   navKey.currentContext!,
//           //   AppRoutes.dashboard,
//           //       (route) => false,
//           // );
//         }
//         return;
//       } else {
//         // Show error dialog
//         CustomSnackbar.redShowSnackBar("Error", response.message);
//
//         // _showErrorDialog(context, "Else Login Failed", response.message);
//       }
//     } catch (e) {
//       CustomSnackbar.redShowSnackBar("Catch Error", e.toString());
//       // _showErrorDialog(context, "Catch Error", e.toString());
//     } finally {
//       setLoading(false);
//       notifyListeners();
//     }
//   }
//SignUp


  // Future<void> signUp() async {
  //   final constituencyid = sp?.getString(LocalConfig.selectConstituency);
  //   final prefs = await SharedPreferences.getInstance();
  //   final bool? isBiomatric = prefs.getBool(BiometricConfig.isBiometricEnabled);
  //   final AuthRepository authRepo = AuthRepository();
  //   setLoading(true);
  //   notifyListeners();
  //   final name = nameController.text;
  //   final email = emailController.text;
  //   final image = uploadImageController.text;
  //   final password = passwordController.text;
  //
  //   try {
  //     log("$email $password");
  //     final response = await authRepo.signUp(name , email,constituencyid,image, password,);
  //
  //     if (response.status) {
  //       log("sign up else status ${response.status}");
  //       log("${response.token} in login provider");
  //       // sp?.putString(LocalConfig.token, response.token ?? "");
  //       sp?.putString(LocalConfig.token, "SignIn");
  //       sp?.putString(LocalConfig.rememberEmail, email);
  //       sp?.putString(LocalConfig.rememberPassword, password);
  //       // Navigator.popAndPushNamed(navKey.currentContext!, AppRoutes.signin);
  //       setLoading(false);
  //       notifyListeners();
  //       await Navigator.pushNamed(
  //         navKey.currentContext!,
  //         AppRoutes.accountSuccessfully,
  //
  //       );
  //       return;
  //     } else {
  //       // Show error dialog
  //       log("sign up else status ${response.status}");
  //       CustomSnackbar.redShowSnackBar("Error", response.message);
  //
  //       // _showErrorDialog(context, "Else Login Failed", response.message);
  //     }
  //   } catch (e) {
  //     CustomSnackbar.redShowSnackBar("Catch Error", e.toString());
  //     // _showErrorDialog(context, "Catch Error", e.toString());
  //   } finally {
  //     setLoading(false);
  //     notifyListeners();
  //     clearController();
  //
  //   }
  // }

}

