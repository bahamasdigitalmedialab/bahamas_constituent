import 'dart:developer';
import 'package:bahamas_constituent/comman/country/country_model.dart';
import 'package:bahamas_constituent/data/services/repository/comman_repo.dart';
import 'package:flutter/material.dart';
class CountryProvider with ChangeNotifier {
  List<DataDetail> _countries = [];
  List<DataDetail> get countries => _countries;
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  void setLoading(bool status) {
    _isLoading = status;
    notifyListeners();
  }
  Map<String, String> headers = {
    "Content-Type": "application/json",
    // "Authorization": "Bearer ${sp?.getString(LocalConfig.token)?.trim()}",
  };
  List<String?> get countriesNames {
    return _countries.map((country) => country.name).toList();
  }





  Future<void> fetchCountries(BuildContext context) async {
    setLoading(true);
    notifyListeners();


  await CommanRepo().fetchCountryList(headers).then((value) {
    log("this is fetch Country api response  ==> ${value?.status}");
    setLoading(false);
    if(value?.status == true){
      log("this is fetch api response true");


      _countries = (value?.body["data"]['data'] as List).map((challenge) =>
          DataDetail.fromJson(challenge as Map<String, dynamic>)).toList();
    }
    // setLoading(false);
    //
    // _constituencies = (value?.body["data"] as List).map((challenge) =>
    //     Constituency.fromJson(challenge as Map<String, dynamic>)).toList();
    },);


    setLoading(false);
    notifyListeners();
  }
}