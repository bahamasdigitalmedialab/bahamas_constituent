

import 'dart:developer';

import '../api/api_constants.dart';
import '../network/networkapiServices.dart';

class AuthRepository {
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

      print(data.toString());
      ResponseHelper? response = await _apiServices.getPostApiResponse(BhamasaApiConstant.verifyotpApiUrl, data, headers);

      return response;
    } catch (e) {

      throw e;
    }
  }

  Future<ResponseHelper?> SendOtpApi(dynamic data, dynamic headers) async {
    try {

      ResponseHelper? response = await _apiServices.getPostApiResponse(BhamasaApiConstant.sendOtpApi, data, headers);

      return response;
    } catch (e) {


      throw e;
    }
  }
  Future<ResponseHelper?> VerifyOtpApi(dynamic data, dynamic headers) async {
    try {

      ResponseHelper? response = await _apiServices.getPostApiResponse(BhamasaApiConstant.verifyotpApiUrl, data, headers);

      return response;
    } catch (e) {


      throw e;
    }
  }

  Future<ResponseHelper?> SignupApi(dynamic data, dynamic headers) async {
    try {
      ResponseHelper? response = await _apiServices.getPostApiResponse(BhamasaApiConstant.signUpApiUrl, data, headers);
      return response;
    } catch (e) {
      throw e;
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
      throw e;
    }
  }

  Future<ResponseHelper?> ForgetPasswordApi(dynamic data, dynamic headers) async {
    try {
      ResponseHelper? response = await _apiServices.getPostApiResponse(BhamasaApiConstant.forgetpasswordApiUrl, data, headers);
      return response;
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseHelper?> ChangePasswordApi(dynamic data, dynamic headers) async {
    try {
      ResponseHelper? response = await _apiServices.getPostApiResponse(BhamasaApiConstant.changepasswordApiUrl, data, headers);
      return response;
    } catch (e) {
      throw e;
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
