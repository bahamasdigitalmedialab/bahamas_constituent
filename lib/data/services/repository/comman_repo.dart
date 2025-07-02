import 'dart:developer';


import '../api/api_constants.dart';
import '../network/networkapiServices.dart';

class CommanRepo {
  final apiServices = NetworkApiService();
  Future<ResponseHelper?> signupApi(dynamic data, dynamic headers) async {
    try {
      ResponseHelper? response = await apiServices.getPostApiResponse(BhamasaApiConstant.signUpApiUrl, data, headers);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<ResponseHelper?> fetchConstituencyList(dynamic headers) async {
    final url = BhamasaApiConstant.constituencyListApi;
    try {
      ResponseHelper? response = await apiServices.getGetApiResponse(url, headers);
      return response;
    } catch (e){
      rethrow;
    }
  }
  Future<ResponseHelper?> fetchCountryList(dynamic headers) async {
    final url = BhamasaApiConstant.countryListApi;
    try {
      ResponseHelper? response = await apiServices.getGetApiResponse(url, headers);
      return response;
    } catch (e){
      rethrow;
    }
  }


  Future<ResponseHelper?> fetchStatesByCountry(dynamic headers, String countryId) async {
    final url = BhamasaApiConstant.stateListByCountryApi + countryId;
    log("response :-");
    try {
      ResponseHelper? response = await apiServices.getGetApiResponse(url, headers);
      return response;
    } catch (e){
      rethrow;
    }
  }
  Future<ResponseHelper?> fetchCityByStates(dynamic headers ,String stateId) async {
    final url = BhamasaApiConstant.cityListByStateApi + stateId;
    try {
      ResponseHelper? response = await apiServices.getGetApiResponse(url, headers);
      return response;
    } catch (e){
      rethrow;
    }
  }

}


