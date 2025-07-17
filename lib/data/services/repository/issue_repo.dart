import 'package:bahamas_constituent/utils/app_imports.dart';

import '../../../screens/event_calender/models/category_model.dart';



class IssueRepo {
  final NetworkApiService _apiServices = NetworkApiService();
  Future<CategoryModel?> fetchCategoryList() async {
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${sp?.getString(LocalConfig.token)?.trim()}",
    };
    final apiServices = NetworkApiService();
    final url = BhamasaApiConstant.getCategoryList;

    try {
      final response = await apiServices.getGetApiResponse(url, headers);

      if (response != null && response.status) {
        return CategoryModel.fromJson(response.body);
      } else {
        print("Failed to load constituencies");
        return null;
      }
    } catch (e) {
      print("Error fetching constituency list: $e");
      return null;
    }
  }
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


      rethrow;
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


      rethrow;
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


      rethrow;
    }
  }
}