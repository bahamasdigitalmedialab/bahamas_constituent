
import 'dart:developer';

import 'package:bahamas_constituent/data/services/network/networkapiServices.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../utils/utils.dart';
import '../api/api_constants.dart';
import '../storage/local_config.dart';
class ProfileRepo {
  final NetworkApiService _apiServices = NetworkApiService();
  Future<ResponseHelper?> fetchProfileData() async {
    final url = BhamasaApiConstant.fetchProfileApi;
    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(LocalConfig.token); // Make sure token is saved correctly
    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {
      ResponseHelper? response = await _apiServices.getGetApiResponse(url ,headers, showMessage: false);
      return response;
    } catch (e,stacktrace) {
      print("stacktrace ==>$stacktrace");
      log("stacktrace ==>$stacktrace");
      // rethrow;
      return ResponseHelper(null, "failed", null, "failed", "failed");
    }
  }
  Future<ResponseHelper?> updateProfile(dynamic data) async {
    final url = BhamasaApiConstant.updateProfile;

    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(LocalConfig.token);
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
      ResponseHelper? response = await _apiServices.getPostApiResponse(url, data ,headers, showMessage: false);
      return response;
    } catch (e) {
      // rethrow;
      return ResponseHelper(
        null, // body
        "Something went wrong. Please try again.", // message
        null, // token
        false, // status
        "FAILED", // statusText
      );
    }
  }

}

