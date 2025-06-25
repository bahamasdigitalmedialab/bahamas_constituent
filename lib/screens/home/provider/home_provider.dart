import 'dart:developer';

import 'package:bahamas_constituent/data/services/repository/home_repo.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';

import '../../../utils/utils.dart';
import '../model/homedata_model.dart';

class HomeProvider extends ChangeNotifier {
  String dateSelected = "2025-05-20";
  bool isLoading = false;
  HomeData? homeData;

  setLoading(bool value){
    isLoading = value;
    notifyListeners();
  }
  setSelectedDate(String value){
    dateSelected = value;
    notifyListeners();
  }
  Future<void> fetchHome(BuildContext context) async {
    setLoading(true);

    final result = await HomeRepo().fetchHomeData(dateSelected);


    log("fetch home data called && response is ${result?.statusText}");
    if (result != null && result.statusText == "SUCCESS") {
      homeData = HomeData.fromJson(result.body['data']);
      log("home Data loaded ==> ${homeData.toString()}");
      setLoading(false);
      notifyListeners();
    } else {
      // setLoading(false);
      setLoading(false);
      Utils.toastMessage("Failed to load home data");
    }


    notifyListeners();
    // notifyListeners();
  }

}