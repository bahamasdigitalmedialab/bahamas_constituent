import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;

import '../api/api_constants.dart';
import '../network/networkapiServices.dart';
class AuthRepository{
  final NetworkApiService _apiServices = NetworkApiService();
  Future<ResponseHelper?> signInApi(dynamic data, dynamic headers) async {
    try {
      ResponseHelper? response = await _apiServices.getPostApiResponse(BhamasaApiConstant.loginApiUrl, data, headers, showMessage: false);
      return response;
    } catch (e) {
      log("error Occurred while login : $e");
      return null;
    }
  }

  Future<ResponseHelper?>VerifySignupOtpApi(dynamic data, dynamic headers) async {
    try {

      log(data.toString());
      ResponseHelper? response = await _apiServices.getPostApiResponse(BhamasaApiConstant.verifyotpApiUrl, data, headers);

      return response;
    } catch (e) {

      rethrow;
    }
  }

  Future<ResponseHelper?> SendOtpApi(dynamic data, dynamic headers) async {
    try {

      ResponseHelper? response = await _apiServices.getPostApiResponse(BhamasaApiConstant.sendOtpApi, data, headers);

      return response;
    } catch (e) {

      return ResponseHelper(null, "failed", null, "failed", "failed");


      // rethrow;
    }
  }

  // Future<ResponseHelper?> VerifyOtpApi(dynamic data, dynamic headers) async {
  //   try {
  //
  //     ResponseHelper? response = await _apiServices.getPostApiResponse(BhamasaApiConstant.verifyotpApiUrl, data, headers);
  //
  //     return response;
  //   } catch (e) {
  //
  //
  //     throw e;
  //   }
  // }




  Future<ResponseHelper?> verifyOtpApi(dynamic data, dynamic headers ) async {
    try {
      ResponseHelper? response = await _apiServices.getPostApiResponse(BhamasaApiConstant.verifyOtpApi, data, headers);
      return response;
    } catch (e) {
      rethrow;
    }
  }
  Future<ResponseHelper?> SignupApi(dynamic data, dynamic headers) async {
    try {
      ResponseHelper? response = await _apiServices.getPostApiResponse(BhamasaApiConstant.signUpApiUrl, data, headers);
      return response;
    } catch (e) {
      rethrow;
    }
  }




  // Future<ResponseHelper?> AddPasswordApi(dynamic data, dynamic headers) async {
  //   try {
  //     ResponseHelper? response = await _apiServices.getPostApiResponse(BhamasaApiConstant.addpasswordApiUrl, data, headers);
  //     return response;
  //   } catch (e) {
  //     throw e;
  //   }
  // }
  Future<ResponseHelper?> ResetPasswordApi(dynamic data, dynamic headers) async {
    try {
      ResponseHelper? response = await _apiServices.getPostApiResponse(BhamasaApiConstant.resetpasswordApiUrl, data, headers);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<ResponseHelper?> ForgetPasswordApi(dynamic data, dynamic headers) async {
    try {
      ResponseHelper? response = await _apiServices.getPostApiResponse(BhamasaApiConstant.forgetpasswordApiUrl, data, headers);
      return response;
    } catch (e) {
      rethrow;
    }
  }


  Future<AuthResponse> signUp(dynamic data1) async {
  // final Map<String, dynamic>data = {
  //   "name": name,
  //   "email": email,
  //   "constituency_id": constituency,
  //   "government_image": image,
  //   "password": password,
  // };
  log("signup authrepo called");
  final url = BhamasaApiConstant.signUpApiUrl;
  final apiService = NetworkApiService();
  final response = await http.post(
    Uri.parse(url),
    headers: {"Content-Type": "application/json"},
    body: jsonEncode(data1),
  ) ;
  if (response.statusCode == 200) {

    return AuthResponse.fromJson(jsonDecode(response.body));
  } else {
    throw Exception("Failed to login");
  }

  }


  Future<ResponseHelper?> ChangePasswordApi(dynamic data, dynamic headers) async {
    try {
      ResponseHelper? response = await _apiServices.getPostApiResponse(BhamasaApiConstant.changepasswordApiUrl, data, headers);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<ResponseHelper?> getprofile(Map<String, String> headers,) async {
    try {
      final String url = BhamasaApiConstant.getprofile;
      ResponseHelper? response = await _apiServices.getGetApiResponse(url, headers, showMessage: false);
      return response;
    } catch (e) {
      return null;
    }
  }

  // Future<ResponseHelper?> ProfileUpdateApi(dynamic data, dynamic headers) async {
  //   try {
  //     ResponseHelper? response = await _apiServices.getPostApiResponse(BhamasaApiConstant.updateprofile, data, headers);
  //     return response;
  //   } catch (e) {
  //     print("Error===>${e.toString()}");
  //     throw e;
  //   }
  // }




}


class AuthResponse {
  final bool status;
  final String message;
  // final User? user;
  final String? token;

  final int exeTime;


  AuthResponse({
    required this.status,
    required this.message,
    // this.user,
    this.token,
    required this.exeTime,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      status: json['status'],
      message: json['message'],
      // user: json['user'] != null ? User.fromJson(json['user']) : null,
      token: json['token'],
      exeTime: json['exeTime'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      // 'user': user?.toJson(),
      'token': token ?? "",
      'exeTime': exeTime,
    };
  }
}