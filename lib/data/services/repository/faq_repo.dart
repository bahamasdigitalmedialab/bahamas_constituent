import '../../../main.dart';
import '../api/api_constants.dart';
import '../network/networkapiServices.dart';
import '../storage/local_config.dart';

class FaqRepo {
  final NetworkApiService _apiServices = NetworkApiService();
  Future<ResponseHelper?> fetchFaqCategory() async {
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${sp?.getString(LocalConfig.token)?.trim()}",
    };
    final apiServices = NetworkApiService();
    // final url = BhamasaApiConstant.getCategoryList + eventId;
    final url = BhamasaApiConstant.faqCategoryListApi;
    try {
      ResponseHelper? response = await _apiServices.getGetApiResponse(url, headers, showMessage: false);
      return response;
    } catch (e) {
      rethrow;
    }
  }
  Future<ResponseHelper?> fetchFaqQuestionList(dynamic data) async {
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${sp?.getString(LocalConfig.token)?.trim()}",
    };
    final apiServices = NetworkApiService();
    // final url = BhamasaApiConstant.getCategoryList + eventId;
    final url = BhamasaApiConstant.faqQuestionListApi;
    try {
      ResponseHelper? response = await _apiServices.getPostApiResponse(url, data,headers, showMessage: false);
      return response;
    } catch (e) {
      rethrow;
    }
  }


}