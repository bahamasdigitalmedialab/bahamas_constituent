import 'package:bahamas_constituent/utils/app_imports.dart';

import '../../../main.dart';
import '../storage/local_config.dart';


class IssueRepo {
  final NetworkApiService _apiServices = NetworkApiService();

  Future<ResponseHelper?> fetchIssueList() async {


    Map<String, String> headers = {
      "Content-Type": "application/json",
         "Authorization": 'Bearer ${sp?.getString(LocalConfig.token)}',
      "Connection": "Keep-Alive",
    };
    try {
      ResponseHelper? response = await _apiServices.getGetApiResponse(BhamasaApiConstant.fetchIssueListApi, headers, showMessage: false);
      return response;
    } catch (e) {


      throw e;
    }
  }
  Future<ResponseHelper?> fetchIssueDetail(String issueId) async {

final url = BhamasaApiConstant.fetchIssueDetailApi + issueId;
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
  Future<ResponseHelper?> createIssue(dynamic data) async {

final url = BhamasaApiConstant.createNewIssue;
    Map<String, String> headers = {
      "Content-Type": "application/json",
         "Authorization": 'Bearer ${sp?.getString(LocalConfig.token)}',
      "Connection": "Keep-Alive",
    };
    try {
      ResponseHelper? response = await _apiServices.getPostApiResponse(url, data ,headers, showMessage: false);
      return response;
    } catch (e) {


      throw e;
    }
  }
}