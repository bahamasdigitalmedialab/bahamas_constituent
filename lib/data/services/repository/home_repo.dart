import 'dart:convert';
import 'dart:developer';
import 'package:bahamas_constituent/utils/app_imports.dart';
class HomeRepo {
  final NetworkApiService _apiServices = NetworkApiService();

  Future<ResponseHelper?> fetchHomeData(String date) async {
final url = BhamasaApiConstant.getHomeData + date;

    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Authorization": 'Bearer ${sp?.getString(LocalConfig.token)}',
      "Connection": "Keep-Alive",
    };
    try {
      ResponseHelper? response = await _apiServices.getGetApiResponse(url, headers, showMessage: false);
      return response;
    } catch (e) {


      throw e;
    }
  }
}
