import 'dart:developer';
import 'package:bahamas_constituent/data/services/storage/local_config.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';
import 'package:flutter/material.dart';
import '../../../data/services/repository/forum_repo.dart';
import '../../../main.dart';
import '../../../utils/utils.dart';
import '../models/thread_list_model.dart';
import '../models/thread_with_comment_model.dart';
class ThreadProvider with ChangeNotifier {
  final ForumRepo forumRepo = ForumRepo();
  bool isTextFieldStatus = false;
  bool isEditingComment = false;
  void openTextField(bool value,  {bool isEditing = false}) {
    isTextFieldStatus = value;
    isEditingComment = isEditing;
    notifyListeners();
  }

  ThreadListData? _threadListModel;
  Thread? _threadDetailModel;
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(bool value){
    _isLoading = value;
    notifyListeners();
  }
  bool isButtonLoading = false;

  setButtonLoading(bool value){
    isButtonLoading = value;
    notifyListeners();
  }
  dynamic selectedThread;
  dynamic selectedThreadId;
  dynamic selectedCommentId ;
  dynamic selectedThreadUserName ;
  dynamic selectedThreadTitle ;
  dynamic selectedThreadImage ;
  ThreadListModel? _filteredThreadList;

  ThreadListModel? get filteredThreadList => _filteredThreadList;
  TextEditingController contentController = TextEditingController();
  // dynamic selectedThreadContent ;
  final TextEditingController commentController = TextEditingController();
  void clearController(){
    commentController.clear();
    notifyListeners();
  }
  Thread? get threadDetailModel => _threadDetailModel;
  ThreadListData? get threadListModel => _threadListModel;
  ThreadWithCommentData? _threadWithCommentModel;
  ThreadWithCommentData? get threadWithCommentModel => _threadWithCommentModel;
  // void filterThreads(String query) {
  //   if (_threadListModel == null) return;
  //   log("$_threadListModel");
  //   if (query.isEmpty) {
  //     _filteredThreadList = _threadListModel; // Reset to full list
  //   } else {
  //     final allMembers = _threadListModel!.data.docs;
  //
  //     final filteredList = allMembers
  //         ?.where((member) =>
  //         member.title.toLowerCase().contains(query.toLowerCase())
  //     )
  //         .toList();
  //
  //     _filteredThreadList = ThreadListModel(
  //       status: _threadListModel!.status,
  //       statusText: _threadListModel!.statusText,
  //       message: _threadListModel!.message,
  //       exeTime: _threadListModel!.exeTime,
  //       data: ThreadListData(
  //         docs: filteredList,
  //         totalDocs: filteredList!.length,
  //         limit: _threadListModel!.data.limit,
  //         page: _threadListModel!.data.page,
  //         totalPages: _threadListModel!.data.totalPages,
  //         pagingCounter: _threadListModel!.data.pagingCounter,
  //         hasPrevPage: _threadListModel!.data.hasPrevPage,
  //         hasNextPage: _threadListModel!.data.hasNextPage,
  //       ),
  //     );
  //   }
  //
  //   notifyListeners();
  // }




  isYou(String id){
    final userId = sp?.getString(LocalConfig.userId);
    if(userId == id){
      return true;
    }
    return false;
  }
  Future<void> createThread(dynamic data) async {
    setLoading(true);

    final result = await forumRepo.createThread(data);
    log("Create Thread api result : ${result?.message} and ${result?.status}");

    if (result?.status &&  result?.message == "Your Thread has been added on Forum successfully") {
      Utils.greenToastMessage("Successfully Created Thread");
      setLoading(false);
fetchThreadList(data['forum_id']);
//     Navigator.pushNamed(navKey.currentContext!, AppRoutes.commentListScreen);
    }
    else {
      Utils.toastMessage("Failed to Create Thread");
      setLoading(false);
    }
    notifyListeners();
  }
  Future<void> editThread(String threadId) async {
Map<String, dynamic> data = {
  "title" : selectedThreadTitle,
  'content' : contentController.text,
};
    setLoading(true);
    final result = await forumRepo.editThread(threadId, data);
    log("edit Thread api result : ${result?.message} and ${result?.status}");
    if (result?.status &&  result?.message == "Your Thread has been update successfully") {
      setLoading(false);
      Utils.greenToastMessage("Successfully Edited Thread");
      Navigator.pop(NavigatorService.navigatorKey.currentContext!);
// fetchThreadList(data['forum_id']).then((value) =>
// );
//     Navigator.pushNamed(navKey.currentContext!, AppRoutes.commentListScreen);
    }
    else {
      Utils.toastMessage("Failed to Edit Thread");
      setLoading(false);
    }
    notifyListeners();
  }
  Future<void> deleteThread(String threadId) async {
    setLoading(true);

    final result = await forumRepo.deleteThread(threadId);
    log("Create Thread api result : ${result?.message} and ${result?.status}");
    if (result?.status &&  result?.message == "thread Deleted successfully" ) {
      Utils.greenToastMessage("Successfully deleted Thread");
      setLoading(false);
      // Navigator.pop(
      //   NavigatorService.navigatorKey.currentContext!,
      //   // navKey.currentContext!,
      //   // AppRoutes.dashboard,
      //   // (route) => false,
      // );

// fetchThreadList(threadId);
//     Navigator.pushNamed(navKey.currentContext!, AppRoutes.accessForums);
    } else {
      setLoading(false);
      Utils.toastMessage("Failed to deleted thread");
    }
    notifyListeners();
  }

  Future<void> fetchThreadList(String forumId) async {
    setLoading(true);

    final result = await forumRepo.fetchThreadList(forumId);
log("thread list result : ${result?.message} and ${result?.status}");
if(result?.status && result?.message =="LIST"){

  _threadListModel = ThreadListData?.fromJson(result?.body['data']);
  notifyListeners();
}
else {
  setLoading(false);
  Utils.toastMessage("Failed to Load Thread list");
}
notifyListeners();
  }
  Future<void> fetchThreadDetail(String threadId) async {
    setLoading(true);

    final result = await forumRepo.fetchThreadDetail(threadId);
    log("this is response message ${result?.message} and status text ${result?.statusText}");

    if(result?.statusText == "SUCCESS"){
      setLoading(false);
      _threadDetailModel =Thread.fromJson(result?.body['data']);
      notifyListeners();
    }
    else {
      setLoading(false);
      Utils.toastMessage("Failed To Load Thread List");
    }
    notifyListeners();
  }
  Future<void> fetchThreadComments(String threadId) async {
    commentController.clear();
    setLoading(true);


    final result = await forumRepo.fetchThreadWithComments(threadId);

    if (result?.message == "LIST" ) {

      _threadWithCommentModel = ThreadWithCommentData.fromJson(result?.body["data"]);
      setLoading(false);
notifyListeners();
    } else {
      Utils.toastMessage("Failed to load thread details");
      setLoading(false);

    }


    notifyListeners();
  }
//   Future<void> editThread(String threadId) async {
//     setLoading(true);
//
//     final content = contentController.text;
//     final result = await ForumRepository().editThread(threadId, selectedThreadTitle , content);
//
//
//     if (result != null && result.status == 200) {
//       setLoading(false);
//
//       Utils.greentoastMessage("Successfully Saved Thread Details");
//
// // fetchThreadList(threadId);
// //     Navigator.pushNamed(navKey.currentContext!, AppRoutes.commentListScreen);
//     } else {
//       setLoading(false);
//
//       Utils.toastMessage("Failed to save thread details");
//     }
//
//
//     notifyListeners();
//   }
//   Future<void> deleteThread(String threadId) async {
//     setLoading(true);
//
//
//     final result = await ForumRepository().deleteThread(threadId );
//
//
//
//     if (result != null && result.status == 200) {
//       Utils.greentoastMessage("Successfully deleted Thread");
//       setLoading(false);
//
//       Navigator.pushNamedAndRemoveUntil(
//         navKey.currentContext!,
//         // navKey.currentContext!,
//         AppRoutes.dashboard,
//             (route) => false,
//       );
//
//
// // fetchThreadList(threadId);
// //     Navigator.pushNamed(navKey.currentContext!, AppRoutes.accessForums);
//     } else {
//       setLoading(false);
//       Utils.toastMessage("Failed to deleted thread");
//     }
//     notifyListeners();
//   }

  //Comments Section
  Future<void> commentOnthread(String threadId,) async {
    setLoading(true);
    log("comment function called");
    final commentContent = commentController.text;
    notifyListeners();
    final result = await forumRepo.commentOnThread(threadId,  commentContent);
log("status text ${result?.statusText}  status ${result?.status}");

    if (result?.statusText== "SUCCESS" && result?.status) {
      Utils.greenToastMessage("Successfully commented on Thread");
      fetchThreadComments(threadId);
      openTextField(false);
      setLoading(false);
// fetchThreadList(threadId);
//     Navigator.pushNamed(navKey.currentContext!, AppRoutes.commentListScreen);
    }
    else {
      Utils.toastMessage("${result?.statusText}");
      setLoading(false);
      // openTextField(false);
      // _isLoading = false;
      // notifyListeners();
    }
    // else {
    // Utils.toastMessage("Failed to commented on Thread");
    // _isLoading = false;
    // notifyListeners();
    // }
    notifyListeners();
  }

  Future<void> deleteComment(String commentId,) async {
    setLoading(true);

    final result = await forumRepo.deleteComment(commentId);


    log("delete comment list result : ${result?.message} and ${result?.status}");

    if (result?.status &&  result?.message == "Comment Deleted successfully") {
      Utils.greenToastMessage("Successfully deleted comment on Thread");
      fetchThreadComments(selectedThreadId);
      setLoading(false);
// fetchThreadList(threadId);
//     Navigator.pushNamed(navKey.currentContext!, AppRoutes.commentListScreen);
    }
    else {
      Utils.toastMessage("Failed to delete Comment");
      setLoading(false);
    }

    notifyListeners();
  }
  Future<void> editComment(String commentId, String threadId) async {
setButtonLoading(true);
    // setLoading(true);
    final content = commentController.text;
    final result = await forumRepo.editComment(commentId, threadId, content);
    log("edit comment list result : ${result?.message} and ${result?.status}");

    if (result?.status && result?.message == "Your Comment has been update successfully") {
      Utils.greenToastMessage("Successfully edited comment");
      setButtonLoading(false);

      // setLoading(false);

      openTextField(false);
      commentController.clear();
      fetchThreadComments(selectedThreadId);
      notifyListeners();
// fetchThreadList(threadId);
//     Navigator.pushNamed(navKey.currentContext!, AppRoutes.commentListScreen);
    }
    else {
      setButtonLoading(false);
      Utils.toastMessage("Failed to Edit comment");
      // setLoading(false);
    }
    notifyListeners();
  }

}
