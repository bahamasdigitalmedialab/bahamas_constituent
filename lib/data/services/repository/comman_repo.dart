import '../api/api_constants.dart';
import '../network/networkapiServices.dart';

class CommanRepo {
  final apiServices = NetworkApiService();
  Future<ResponseHelper?> signupApi(dynamic data, dynamic headers) async {
    try {
      ResponseHelper? response = await apiServices.getPostApiResponse(BhamasaApiConstant.signUpApiUrl, data, headers);
      return response;
    } catch (e) {
      throw e;
    }
  }

  Future<ResponseHelper?> fetchConstituencyList(dynamic headers) async {
    final url = BhamasaApiConstant.constituencyListApi;
    try {
      ResponseHelper? response = await apiServices.getGetApiResponse(url, headers);
      return response;
    } catch (e){
      throw e;
    }
  }
  Future<ResponseHelper?> fetchCountryList(dynamic headers) async {
    final url = BhamasaApiConstant.countryListApi;
    try {
      ResponseHelper? response = await apiServices.getGetApiResponse(url, headers);
      return response;
    } catch (e){
      throw e;
    }
  }

}


