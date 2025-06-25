import 'package:flutter/cupertino.dart';
import '../../../data/services/repository/term_repo.dart';
import '../../../utils/utils.dart';
import '../term_model.dart';

class TermProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(bool value){
    _isLoading = value;
    notifyListeners();
  }

  ContentModel? _termContent;
  ContentModel? get termContent => _termContent;

  Future<void> fetchContent(String slug) async {


    setLoading(true);

    final result = await TermRepo().getContent(slug);


    if (result != null && result.status) {
      _termContent = result;
      setLoading(false);
    }
    else {
      Utils.toastMessage("Failed to fetch content");
      setLoading(false);

    }
  }


}