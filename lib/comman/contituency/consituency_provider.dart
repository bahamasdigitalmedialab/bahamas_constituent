
import 'dart:developer';



import 'package:flutter/material.dart';

import '../../data/services/repository/comman_repo.dart';
import '../../utils/utils.dart';
import '../country/country_model.dart';
import 'consituency_model.dart';

class ConstituencyProvider with ChangeNotifier {
  List<Constituency> _constituencies = [];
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


  List<Constituency> get constituencies => _constituencies;
  List<String> get constituencyNames {
    return _constituencies.map((constituency) => constituency.name).toList();
  }

  Future<void> fetchConstituencies(BuildContext context) async {
    setLoading(true);
    notifyListeners();


  await CommanRepo().fetchConstituencyList(headers).then((value) {
    log("this is fetch api response  ==> ${value?.status}");
    setLoading(false);
    if(value?.status == true){
      log("this is fetch api response true");


      _constituencies = (value?.body["data"] as List).map((challenge) =>
          Constituency.fromJson(challenge as Map<String, dynamic>)).toList();
    }
    // setLoading(false);
    //
    // _constituencies = (value?.body["data"] as List).map((challenge) =>
    //     Constituency.fromJson(challenge as Map<String, dynamic>)).toList();
    },);
    //
    // if (result != null && result.status) {
    //   _constituencies = result.data;
    //   log("this is constituecies list length ${_constituencies.length.toString()}");
    // } else {
    //   // Show error or navigate back
    //   Utils.toastMessage(result?.message ?? "Failed to load data");
    // }

    setLoading(false);
    notifyListeners();
  }


  List<DataDetail> _countries = [];
  List<DataDetail> get countries => _countries;

  List<String> get countriesNames {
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