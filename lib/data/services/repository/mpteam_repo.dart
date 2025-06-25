import 'dart:convert';
import 'dart:developer';
import 'package:bahamas_constituent/utils/app_imports.dart';
class MpTeamRepo {
  final NetworkApiService _apiServices = NetworkApiService();

  Future<ResponseHelper?> fetchMpTeam() async {
    final url = BhamasaApiConstant.mpteamListApi;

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
