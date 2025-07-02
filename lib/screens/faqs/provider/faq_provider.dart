import 'dart:developer';

import 'package:bahamas_constituent/data/services/repository/faq_repo.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';

import '../model/faq_category_list.dart';
import '../model/faq_question_List.dart';

class FaqProvider extends ChangeNotifier {
  final FaqRepo faqRepo = FaqRepo();
bool isLoading = false;
setLoading(bool value){
  isLoading = value;
  notifyListeners();
}

  FaqCategoryList? _faqCategoryList;
  FaqCategoryList? get faqCategoryList => _faqCategoryList;


  FaqQuestion? _faqQuestionList;
  FaqQuestion? get faqQuestionList => _faqQuestionList;



  Future<void> fetchCategoryList() async {
    setLoading(true);
    final result = await faqRepo.fetchFaqCategory();
    log("this is result status ${result?.status} and statustext : ${result?.statusText}");
    if (result?.status && result?.statusText == "SUCCESS") {
      setLoading(false);
      _faqCategoryList = FaqCategoryList.fromJson(result?.body["data"]);
      // _resourceCategoryList = ResourceCategoryList.fromJson(result?.body['data']);
      notifyListeners();
    } else {
      setLoading(false);
      Utils.toastMessage("Failed to load Faq List");
    }
    notifyListeners();
  }

  Future<void> fetchFaqQuestionList(String category) async {
    setLoading(true);
Map<String, dynamic> data = {
  "category" :category
};
    final result = await faqRepo.fetchFaqQuestionList(data);
    log("this is result status ${result?.status} and statustext : ${result?.statusText}");
    if (result?.status && result?.statusText == "SUCCESS") {
      setLoading(false);
      _faqQuestionList = FaqQuestion.fromJson(result?.body["data"]);
      // _resourceCategoryList = ResourceCategoryList.fromJson(result?.body['data']);
      notifyListeners();
    } else {
      setLoading(false);
      Utils.toastMessage("Failed to load Faq Question List");
    }
    notifyListeners();
  }

}