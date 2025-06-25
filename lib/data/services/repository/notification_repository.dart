

import 'package:http/http.dart' as http;

import '../../../utils/app_imports.dart';
import '../../../utils/utils.dart';
import '../api/api_constants.dart';

class NotificationRepo {

  Future<ResponseHelper?> NotificationList() async {
    final NetworkApiService _apiServices = NetworkApiService();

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
      ResponseHelper? response = await _apiServices.getGetApiResponse(url, headers, showMessage: false);

      return response;

    } catch (e, stacked) {
      debugPrint("error occured on fetch notification : $stacked");
      throw e;

    }
  }
  Future<ResponseHelper?> ReadNotification(String NotificationId) async {
    final url = Uri.parse(BhamasaApiConstant.readAllNotificationGetApi + NotificationId);
    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(LocalConfig.token);
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {
      // final response1 = await apiServices.getGetApiResponse(url1, headers);
      // log("this is new response ==> ${response1?.body}");

    } catch (e, stacked) {
      print("Error While Reading Notification: $e");
      print("Error While Reading Notification: $stacked");

      return null;
    }
  }
  Future<ResponseHelper?> unReadNotification(String notificationId) async {
    final url = Uri.parse(BhamasaApiConstant.unReadAllNotificationGetApi + notificationId);
    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(LocalConfig.token);
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {
      // final response1 = await apiServices.getGetApiResponse(url1, headers);
      // log("this is new response ==> ${response1?.body}");

    } catch (e, stacked) {
      print("Error While UnReading Notification: $e");
      print("Error While UnReading Notification: $stacked");

      return null;
    }
  }
  Future<ResponseHelper?> deleteNotification(String notificationId) async {
    final url = Uri.parse(BhamasaApiConstant.deleteNotificationGetApi + notificationId);
    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(LocalConfig.token);
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {

    } catch (e, stacked) {
      print("Error While Deleting Notification: $e");
      print("Error While Deleting Notification: $stacked");
      Utils.toastMessage("An error occurred while Deleting Notification");
      return null;
    }
  }
  Future<ResponseHelper?> turnOnOff() async {
    final url = Uri.parse(BhamasaApiConstant.turnOnOffApiPostApi);
    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(LocalConfig.token);
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {
      // final response1 = await apiServices.getGetApiResponse(url1, headers);
      // log("this is new response ==> ${response1?.body}");

    } catch (e, stacked) {
      print("Error While Turning Notification: $stacked");

      return null;
    }
  }

}