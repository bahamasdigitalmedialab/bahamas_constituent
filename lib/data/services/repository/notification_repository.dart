

import 'dart:developer';


import '../../../utils/app_imports.dart';

class NotificationRepo {
  final NetworkApiService apiServices = NetworkApiService();

  Future<ResponseHelper?> NotificationList() async {
    final url = BhamasaApiConstant.notificationGetApi;
    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(LocalConfig.token);
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {
      // final response1 = await apiServices.getGetApiResponse(url1, headers);
      // log("this is new response ==> ${response1?.body}");
      ResponseHelper? response = await apiServices.getGetApiResponse(url, headers, showMessage: false);
      return response;
    } catch (e, stacked) {
      debugPrint("error occured on fetch notification : $stacked");
      rethrow;

    }
  }
  Future<ResponseHelper?> ReadNotification(String NotificationId) async {
    final url = BhamasaApiConstant.readAllNotificationGetApi + NotificationId;
    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(LocalConfig.token);
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {
      ResponseHelper? response = await apiServices.getGetApiResponse(url, headers);
      log("this is new response ==> ${response?.body}");
      return response;

    } catch (e, stacked) {
      print("Error While Reading Notification: $e");
      print("Error While Reading Notification: $stacked");

      return null;
    }
  }
  Future<ResponseHelper?> unReadNotification(String notificationId) async {
    final url = BhamasaApiConstant.unReadAllNotificationGetApi + notificationId;
    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(LocalConfig.token);
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {
      final response = await apiServices.getGetApiResponse(url, headers);
      log("this is new response ==> ${response?.body}");
      return response;

    } catch (e, stacked) {
      print("Error While UnReading Notification: $e");
      print("Error While UnReading Notification: $stacked");

      return null;
    }
  }
  Future<ResponseHelper?> deleteNotification(String notificationId) async {
    final url = BhamasaApiConstant.deleteNotificationGetApi + notificationId;
    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(LocalConfig.token);
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {
      final response = await apiServices.getGetApiResponse(url, headers);
return response;
    } catch (e, stacked) {
      print("Error While Deleting Notification: $e");
      print("Error While Deleting Notification: $stacked");
      // Utils.toastMessage("An error occurred while Deleting Notification");
      return null;
    }
  }
  Future<ResponseHelper?> turnOnOff() async {
    final url = BhamasaApiConstant.turnOnOffApiPostApi;
    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(LocalConfig.token);
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {
      final response = await apiServices.getPostApiResponse(url,{}, headers);
      log("this is new response ==> ${response?.body}");
      return response;
    } catch (e, stacked) {
      print("Error While Turning Notification: $stacked");

      return null;
    }
  }

}