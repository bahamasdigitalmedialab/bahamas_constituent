import 'dart:developer';

import '../../../main.dart';
import '../api/api_constants.dart';
import '../network/networkapiServices.dart';
import '../storage/local_config.dart';

class ResourceRepo {
  final NetworkApiService _apiServices = NetworkApiService();


  Future<ResponseHelper?> fetchResourceCategory() async {
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${sp?.getString(LocalConfig.token)?.trim()}",
    };
    final apiServices = NetworkApiService();
    // final url = BhamasaApiConstant.getCategoryList + eventId;
    final url = BhamasaApiConstant.resouceCategoryListApi;
    try {
      ResponseHelper? response = await _apiServices.getGetApiResponse(url, headers, showMessage: false);
      return response;
    } catch (e) {
      rethrow;
    }
  }
  Future<ResponseHelper?> fetchResourceDetail(dynamic data) async {
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${sp?.getString(LocalConfig.token)?.trim()}",
    };
    final apiServices = NetworkApiService();
    // final url = BhamasaApiConstant.getCategoryList + eventId;
    final url = BhamasaApiConstant.resourceDetailApi;
    try {
      ResponseHelper? response = await _apiServices.getPostApiResponse(url, data, headers, showMessage: false,  );
      return response;
    } catch (e ,stacked) {
      log("stacked error in resourceDetail : $stacked");
      rethrow;
    }
  }
}