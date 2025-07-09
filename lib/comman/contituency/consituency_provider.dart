
import 'dart:developer';



import 'package:bahamas_constituent/utils/app_imports.dart';
import 'package:flutter/material.dart';

import '../../data/services/repository/comman_repo.dart';

import '../country/country_model.dart';
import '../country/state_model.dart';
import 'consituency_model.dart';

class ConstituencyProvider with ChangeNotifier {
  final CommanRepo commanRepo = CommanRepo();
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

  dynamic countryId = "17";
  Future<void> setCountryId(dynamic value) async {
    print("Selected City ID: $value");
    countryId = value;
    _states = [];
    await fetchStatesByCountry();
    notifyListeners();
  }
  dynamic stateId = "3870";
  setStateId(dynamic value){
    print("Selected State ID: $value");
    // fetchStatesByCountry(NavigatorService.navigatorKey.currentContext!);

    stateId = value;
    notifyListeners();
  }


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
  List<StateData> _states = [];
  List<StateData> get states => _states;

  List<String> get statesName {
    return _states.map((states) => states.name).toList();
  }


  Future<void> fetchCountries(BuildContext context) async {
    setLoading(true);
    // notifyListeners();


    await CommanRepo().fetchCountryList(headers).then((value) {
      log("this is fetch Country api response  ==> ${value?.status}");
      setLoading(false);
      if(value?.status == true){
        log("this is fetch api response true");


        _countries = (value?.body["data"]['data'] as List).map((challenge) =>
            DataDetail.fromJson(challenge as Map<String, dynamic>)).toList();
      }
      setLoading(false);
      //
      // _constituencies = (value?.body["data"] as List).map((challenge) =>
      //     Constituency.fromJson(challenge as Map<String, dynamic>)).toList();
    },);


    setLoading(false);
    notifyListeners();
  }

  Future<void> fetchStatesByCountry() async {
    log("fetchStatesByCountry called with $countryId");

    try {
      dynamic response;
      try {
        response = await commanRepo.fetchStatesByCountry(headers, countryId.toString());
      } catch (e,stac) {
        print("Error during API call: $e");
        print("Error during API call: $stac");
        return;
      }

      log("API Response for fetchStatesByCountry: ${response?.status}");

      if (response?.status == true) {
        _states = (response?.body["data"] as List)
            .map((e) => StateData.fromJson(e as Map<String, dynamic>))
            .toList();
        // final selected = _states.firstWhere((c) => c[0]);
        // sp?.putString(LocalConfig.selectState, selected.id.t?oString());
        log("States fetched successfully, count: ${_states.length}");
        notifyListeners();
      } else {
        log("API returned false status");
      }
    } catch (e, stacktrace) {
      print("Exception in fetchStatesByCountry: $e");
      print("Stacktrace: $stacktrace");
    }
  }


  // Future<void> fetchStatesByCountry() async {
  //
  //   log("fetchStatesByCountry called $countryId");
  //   try{
  //   final response = await commanRepo.fetchStatesByCountry(headers, countryId);
  //   log("fetchStatesByCountry called 2 $countryId");
  //   log("this is fetch Country api response  ==> ${response?.status}");
  //   if(response?.status == true){
  //     // setLoading(false);
  //     log("this is fetch States api response true");
  //     _states = (response?.body["data"] as List).map((challenge) =>
  //         StateData.fromJson(challenge as Map<String, dynamic>)).toList();
  //     notifyListeners();
  //   }
  //   // await CommanRepo().fetchStatesByCountry(headers, countryId).then((value) {
  //   //   log("this is fetch Country api response  ==> ${value?.status}");
  //   //   if(value?.status == true){
  //   //     // setLoading(false);
  //   //
  //   //     log("this is fetch States api response true");
  //   //
  //   //
  //   //     _states = (value?.body["data"] as List).map((challenge) =>
  //   //         StateData.fromJson(challenge as Map<String, dynamic>)).toList();
  //   //     notifyListeners();
  //   //   }
  //   //   // setLoading(false);
  //   //   //
  //   //   // _constituencies = (value?.body["data"] as List).map((challenge) =>
  //   //   //     Constituency.fromJson(challenge as Map<String, dynamic>)).toList();
  //   // },    );
  //
  //
  //   // setLoading(false);
  //   notifyListeners();}catch(e,stacktrace){
  //     print("ee===>${e.toString()}");
  //     print("stack===>${stacktrace.toString()}");
  //   }
  //
  // }
  Future<void> fetchCityByStates(BuildContext context) async {
    setLoading(true);
    notifyListeners();


    await CommanRepo().fetchCountryList(headers).then((value) {
      log("this is fetch Country api response  ==> ${value?.status}");
      setLoading(false);
      if(value?.status == true){
        setLoading(false);

        log("this is fetch api response true");


        _countries = (value?.body["data"]['data'] as List).map((challenge) =>
            DataDetail.fromJson(challenge as Map<String, dynamic>)).toList();
      }
      // setLoading(false);
      setLoading(false);
      //
      // _constituencies = (value?.body["data"] as List).map((challenge) =>
      //     Constituency.fromJson(challenge as Map<String, dynamic>)).toList();
    },);


    setLoading(false);
    notifyListeners();
  }
}