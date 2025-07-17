import 'package:bahamas_constituent/utils/app_imports.dart';



class BillRepo {
  final NetworkApiService _apiServices = NetworkApiService();

  Future<ResponseHelper?> fetchIssueList() async {


    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Authorization": 'Bearer ${sp?.getString(LocalConfig.token)}',
      "Connection": "Keep-Alive",
    };
    try {
      ResponseHelper? response = await _apiServices.getGetApiResponse(BhamasaApiConstant.billProposalListApi, headers, showMessage: false);
      return response;
    } catch (e) {


      rethrow;
    }
  }
  Future<ResponseHelper?> fetchIssueDetail(String issueId) async {

    final url = BhamasaApiConstant.billProposalDetailApi + issueId;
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
    final url = BhamasaApiConstant.ProposeNewBillApi;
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