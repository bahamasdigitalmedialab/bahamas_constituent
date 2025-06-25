
import 'dart:developer';

import 'package:flutter/cupertino.dart';

import '../../../data/services/repository/forum_repo.dart';
import '../../../utils/utils.dart';
import '../models/forum_model.dart';

class AccessForumsProvider extends ChangeNotifier {
  final ForumRepo forumRepo = ForumRepo();

  bool isTextFieldStatus = false;
  final TextEditingController queryController = TextEditingController();
  void openTextField(bool value) {
    isTextFieldStatus = value;
    notifyListeners();
  }
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(
      bool value
      ){
    _isLoading = value;
notifyListeners();
  }
  bool? isSelected;
  void changeEdit(bool value){
    isSelected = value;
    notifyListeners();
  }

  ForumData? _filteredForumListModel;
  ForumData? get filteredForumListModel => _filteredForumListModel;


  ForumData? _forumModel;
  ForumData? get forumModel => _forumModel;

  void filterForums(String query) {
    if (_forumModel == null) return;

    if (query.isEmpty) {
      _filteredForumListModel = _forumModel;
    } else {
      final allForums = _forumModel!.docs;
      final filteredList = allForums?.where((forum) {
        // final idMatch = forum.id.toLowerCase().contains(query.toLowerCase());
        final titleMatch = forum.name.toLowerCase().contains(query.toLowerCase());
        // final descMatch = forum..toLowerCase().contains(query.toLowerCase());

        return titleMatch;
      }).toList();

      _filteredForumListModel =  ForumData(
          docs: filteredList,
          totalDocs: filteredList!.length,
          limit: _forumModel!.limit,
          page: _forumModel!.page,
          totalPages: _forumModel!.totalPages,
          pagingCounter: _forumModel!.pagingCounter,
          hasPrevPage: _forumModel!.hasPrevPage,
          hasNextPage: _forumModel!.hasNextPage,
          prevPage: _forumModel!.prevPage,
          nextPage: _forumModel!.nextPage,

      );
    }

    notifyListeners();
  }
  Future<void> fetchForum(BuildContext context) async {
setLoading(true);

  final result = await forumRepo.fetchForumList();


  if (result != null && result.message == "List") {
    setLoading(false);

  _forumModel = ForumData.fromJson(result.body['data']);
    _filteredForumListModel = ForumData.fromJson(result.body['data']);
    notifyListeners();
  } else {
  // Handle error
    setLoading(false);

  Utils.toastMessage("Failed to load forum list");
  }
  // setLoading(false);
  notifyListeners();
  }

}
