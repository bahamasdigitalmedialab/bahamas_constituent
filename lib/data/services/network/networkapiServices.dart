import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:http/http.dart' as http;

import '../../../utils/app_imports.dart';
import '../../../utils/utils.dart';
import '../app_exception.dart';

class NetworkApiService {

 // static  Map<String, String> headers = {
 //    "Content-Type": "application/json",
 //    "Authorization": 'Bearer ${sp?.getString(LocalConfig.token)?.trim()}',
 //    "Connection": "Keep-Alive",
 //    "Keep-Alive": "timeout=5, max=1000",
 //  };

  Future<ResponseHelper?> getGetApiResponse(
      String url,
      dynamic headers,
      {bool showMessage = false, Map<String, String>? params}
      ) async {
    dynamic responseJson;
    try {
      final uri = Uri.parse(url);
      // Ensure params are not null before applying them
      final finalUri = params != null && params.isNotEmpty
          ? uri.replace(queryParameters: params)
          : uri;
      final response = await http.get(finalUri, headers: headers,).timeout(Duration(seconds: 10));
      responseJson = await validateResponse(response, showMessage, false);
    } on SocketException {
      Utils.toastMessage("No Internet connection");
      throw FetchDataException('No Internet connection');
    } catch (e) {
      log("API request error: $e");
    }
    return responseJson;
  }

  Future<ResponseHelper?> deleteApiResponse(
    String url,
    dynamic headers, {
    bool showMessage = true,
    dynamic params,
  }) async {
    dynamic responseJson;
    try {
      final response = await http
          .delete(
            Uri.parse(url).replace(queryParameters: params),
            headers: headers,
          )
          .timeout(const Duration(seconds: 15));
      responseJson = await validateResponse(response, showMessage, false);
    } on SocketException {
      Utils.toastMessage("No Internet connection");
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  Future<ResponseHelper?> getPostApiResponse(String url, dynamic data, dynamic headers, {bool showMessage = false}) async {
    ResponseHelper? responseJson;

    try {
      http.Response response = await http.post(Uri.parse(url), body: jsonEncode(data), headers: headers).timeout(const Duration(seconds: 10));

      responseJson = await validateResponse(response, showMessage, false);
    } on SocketException {
      Utils.toastMessage("No Internet connection");
      throw FetchDataException('No Internet connection');
    } catch (e,stacktrace) {
      log("Error getPostApiResponse >>>>>>>> ${e.toString()} ${stacktrace.toString()}");
    }

    return responseJson;
  }

  // put api
  Future<ResponseHelper?> putApiResponse(String url, dynamic data, dynamic headers, {bool showMessage = false}) async {
    ResponseHelper? responseJson;

    try {
      http.Response response = await http
          .put(
            Uri.parse(url),
            body: jsonEncode(data),
            headers: headers,
          )
          .timeout(const Duration(seconds: 15));

      responseJson = await validateResponse(response, showMessage, true);
    } on SocketException {
      Utils.toastMessage("No Internet connection");
      throw FetchDataException('No Internet connection');
    } catch (e) {
      log("Error in putApiResponse >>>>>>>> ${e.toString()}");
    }
    log("PUT RESPONSE >>>>>>>> ${responseJson?.body?.toString() ?? ""}");
    return responseJson;
  }

  ///[check for valid response]
  Future<ResponseHelper> validateResponse(http.Response? response, bool showMessage, bool redMessage) async {
    if (response != null) {
      final jsonBody = jsonResponse(response.body);

      switch (response.statusCode) {
      // if (message == "ACCOUNT_INACTIVE") {
          //
          //   Navigator.pushNamedAndRemoveUntil(
          //     NavigatorService.navigatorKey.currentContext!,
          //     AppRoutes.signin,
          //         (route) => false,
          //   );
          //
          //   // Return early if needed
          //   return ResponseHelper(jsonBody, message, jsonBody['token'], false, jsonBody['statusText']);
          // }

        case 200:
        case 201:
             if (jsonBody.containsKey("token")) {}
          if (checkStatus(jsonBody['status'])) {
            if (showMessage) {
              Utils.toastMessage(checkMessage(jsonBody) ?? "N/a error");

              // CustomSnackbar.greenShowSnackBar("", checkMessage(jsonBody) ?? "");
            }
          } else {
            log("redMessage3 =====> $redMessage");
            if (redMessage) {
              log("redMessage4 =====> $redMessage");
              Utils.toastMessage("$redMessage");
              // CustomSnackbar.redShowSnackBar("", checkMessage(jsonBody) ?? "", redMessage: redMessage);
            }
          }
          return ResponseHelper(jsonBody, jsonBody['message'], jsonBody['token'], checkStatus(jsonBody['status']),jsonBody['statusText'] );

        default:log("redMessage2 =====> $redMessage");
          if (redMessage) {
            Utils.toastMessage("$redMessage");

            // CustomSnackbar.redShowSnackBar("", checkMessage(jsonBody) ?? "", redMessage: redMessage);
          }

          return ResponseHelper(jsonBody, checkMessage(jsonBody), "", checkStatus(jsonBody['status']), jsonBody['statusText']);
      }
    } else {
      return ResponseHelper(null, "response is empty", "", false, "");
    }
  }
  bool checkStatus(dynamic status) {
    if (status == true || status == 200 || status == 201) {
      return true;
    }
    if(status == 400){
    // final message = checkMessage(jsonBody);
    // log("this is message response $message");
    // ✅ Check for inactive account
    Utils.toastMessage("Your account is inactive. Please login again.");
    // showAlert();
    sp?.putString(LocalConfig.token, "SignIn");
    sp?.putBool(LocalConfig.isRememberMeChecked, false);
    Navigator.pushNamedAndRemoveUntil(NavigatorService.navigatorKey.currentContext!, AppRoutes.signin, (route) => false,);
return false;
    }
    if(status == 500){
      Utils.toastMessage("Token Expired ! login Again");
      sp?.putString(LocalConfig.token, "SignIn");
      sp?.putBool(LocalConfig.isRememberMeChecked, false);
      Navigator.pushNamedAndRemoveUntil(NavigatorService.navigatorKey.currentContext!, AppRoutes.signin, (route) => false,);
      return false;
    }
    return false;
  }

  dynamic jsonResponse(String? body) {
    if (body == null) {
      return;
    } else {
      return jsonDecode(body);
    }
  }

  String? checkMessage(dynamic body) {
    if (body.containsKey('errors') && body['errors'] is List && body['errors'].isNotEmpty) {
      return body['errors'][0]['message'];
    }
    if (!checkStatus(body['status'])) {
      if (body["data"] != null && body['data'].isNotEmpty) {
        if (body['data'].containsKey("error")) {
          return body["data"]["error"][0];
        } else {
          return body['message'];
        }
      } else {
        return body['message'];
      }
    } else {
      return body['message'];
    }
  }

  String getPrettyJSONString(jsonObject) {
    var encoder = const JsonEncoder.withIndent("     ");
    return encoder.convert(jsonObject);
  }
}
showAlert() async {
  return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
    // sp?.putString(LocalConfig.token, "SignIn");
    // Navigator.of(NavigatorService.navigatorKey.currentContext!).pop();
    log("back button tapped");
    // Navigator.pushNamedAndRemoveUntil(NavigatorService.navigatorKey.currentContext!,AppRoutes.signin,(route) => false);
      },
      child:await showDialog(
    barrierDismissible: false,
    context:
    NavigatorService.navigatorKey.currentContext!,
    builder:
        (BuildContext
    context) {
      return AlertDialog(
        contentPadding: EdgeInsets.symmetric(
            vertical: 10.h,
            horizontal: 10.w),
        backgroundColor:
        AppColors.white,
        content:
        SizedBox(
          height:
          250.h,
          child:
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(height: 30.h, width: 30.w),
                  Image.asset(AppAssets.lockIcon, height: 100.w, width: 100.w),
                  InkWell(
                      onTap: () {
                        // sp?.putString(LocalConfig.token, "SignIn");
                        // Navigator.of(context).pop();
                        // Navigator.pushNamedAndRemoveUntil(context,AppRoutes.signin,(route) => false);
                        Navigator.of(context).pop();
                      },
                      child: Image.asset(AppAssets.iconClear, height: 35.w, width: 35.w, fit: BoxFit.fill)),
                ],
              ),
              SizedBox(height: 10.h),
              // BahamasTextWidget(
              //   text: "Are you sure?",
              //   fontSize: 20.sp,
              //   fontWeight: FontWeight.w600,
              //   color: AppColors.blackBlue,
              // ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: BahamasTextWidget(
                  text: "You Account Has Been InActive or Deleted Please Login Again.",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey,
                ),
              ),
              SizedBox(height: 15.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 45.w),
                child: BahamasButton(
                  height: 40.h,
                  textStyle: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w700, color: AppColors.white),
                  radius: BorderRadius.circular(50.r),
                  onTap: () {
                    // final loginProvider = Provider.of<LoginProvider>(context, listen: false);
                    // loginProvider.clearRememberCred();
                    sp?.putString(LocalConfig.token, "SignIn");
                    Navigator.of(context).pop();
                    Navigator.pushNamedAndRemoveUntil(context,AppRoutes.signin,(route) => false);
                    // log("confirm Delete thread");
                  },
                  buttonText: 'Login Again',
                ),
              ),
            ],
          ),
        ),
      );
    },
  ));
}
class ResponseHelper {
  dynamic body;
  dynamic status;
  dynamic statusText;
  String? message;
  String? token;

  ResponseHelper(
      this.body,
      this.message,
  this.token,
      this.status,
  this.statusText,

      );
}
