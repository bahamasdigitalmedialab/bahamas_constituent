
import 'dart:convert';
import 'dart:developer';

import 'package:bahamas_constituent/utils/app_imports.dart';
class ForumRepo {
  final NetworkApiService _apiServices = NetworkApiService();

  Future<ResponseHelper?> createThread(dynamic data) async {
    final url = BhamasaApiConstant.addThread;

    // final Map<String, dynamic>data = {
    //   "content": commentId
    // };
    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(LocalConfig.token);



    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {
      ResponseHelper? response = await _apiServices.getPostApiResponse(url,
          data,headers, showMessage: false);
      return response;
    } catch (e) {
      print("error ocrurred while creating Thread $e");
      return ResponseHelper(null, "failed", token, "100", "failed");
      // rethrow;
    }
  }


  Future<ResponseHelper?> deleteThread(String threadId) async {
    final url = BhamasaApiConstant.deleteThread + threadId;

    // final Map<String, dynamic>data = {
    //   "title": title, "content": content
    // };
    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(LocalConfig.token);

    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
      ResponseHelper? response = await _apiServices.getPostApiResponse(url,
          {} ,headers, showMessage: false);
      return response;
    } catch (e) {
      rethrow;
    }
  }



  Future<ResponseHelper?> fetchForumList() async {
    final url = BhamasaApiConstant.getForumListApi;

    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Authorization": 'Bearer ${sp?.getString(LocalConfig.token)}',
      "Connection": "Keep-Alive",
    };
    try {
      ResponseHelper? response = await _apiServices.getGetApiResponse(url, headers, showMessage: false);
      return response;
    } catch (e) {


      rethrow;
    }
  }
  Future<ResponseHelper?> fetchThreadDetail(String threadId) async {
    final url = BhamasaApiConstant.threadDetail + threadId;

    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(LocalConfig.token);


    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
      ResponseHelper? response = await _apiServices.getGetApiResponse(url, headers, showMessage: false);
      return response;
    } catch (e) {


      rethrow;
    }
  }
  Future<ResponseHelper?> fetchThreadList(String forumId) async {
    final url = BhamasaApiConstant.threadList + forumId;

    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(LocalConfig.token);

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
      ResponseHelper? response = await _apiServices.getGetApiResponse(url, headers, showMessage: false);
      return response;
    } catch (e) {


      rethrow;
    }
  }
  Future<ResponseHelper?> fetchThreadWithComments(String threadId) async {
    final url = BhamasaApiConstant.threadWithComment + threadId;

    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(LocalConfig.token);


    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
      ResponseHelper? response = await _apiServices.getGetApiResponse(url, headers, showMessage: false);
      return response;
    } catch (e) {


      rethrow;
    }
  }
  Future<ResponseHelper?> commentOnThread(String threadId, String content) async {
    log("comment on threed repo");
    final url = BhamasaApiConstant.commentOnThread;

    final Map<String, dynamic>data = {
      "content": content, "thread_id": threadId
    };
    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(LocalConfig.token);
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
      ResponseHelper? response = await _apiServices.getPostApiResponse(url,data ,headers, showMessage: false);
      return response;
    } catch (e) {
      rethrow;
    }
  }
  Future<ResponseHelper?> deleteComment(String commentId,) async {
    final url = BhamasaApiConstant.deleteComment + commentId;

    // final Map<String, dynamic>data = {
    //   "content": commentId
    // };
    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(LocalConfig.token);



    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {
      ResponseHelper? response = await _apiServices.getPostApiResponse(url,
          {},headers, showMessage: false);
      return response;
    } catch (e) {
      rethrow;
    }
  }
  Future<ResponseHelper?> editComment(String commentId,String threadId, String content) async {
    final url = BhamasaApiConstant.editComment + commentId;
    final Map<String, dynamic>data = {
      "content": content,
      "thread_id" :threadId
    };
    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(LocalConfig.token);
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {
      ResponseHelper? response = await _apiServices.getPostApiResponse(url,data,headers, showMessage: false);
      return response;
    } catch (e) {
      rethrow;
    }
  }
  //thread Section
  Future<ResponseHelper?> editThread(String threadId, dynamic data) async {
    final url = BhamasaApiConstant.editThread + threadId;

    // final Map<String, dynamic>data = {
    //   "title": title, "content": content
    // };
    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(LocalConfig.token);
    //
    // if (token == null || token.isEmpty) {
    //   Utils.toastMessage("Authentication token not found");
    //   return null;
    // }

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",

    };

    try {
      ResponseHelper? response = await _apiServices.getPostApiResponse(url,data, headers, showMessage: false);
      return response;
    } catch (e) {


      rethrow;
    }
  }

}
