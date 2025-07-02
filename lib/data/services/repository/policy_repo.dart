import 'package:bahamas_constituent/utils/app_imports.dart';
class PolicyRepo {
  final NetworkApiService _apiServices = NetworkApiService();

  Future<ResponseHelper?> fetchPolicyList() async {
    final url = BhamasaApiConstant.getPolicyList;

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
  Future<ResponseHelper?> fetchPolicyDetail(String policyId) async {
    final url = BhamasaApiConstant.getPolicyDetail + policyId;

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
}
