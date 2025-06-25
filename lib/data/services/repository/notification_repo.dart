//
// import '../api/api_constants.dart';
// import '../network/networkapiServices.dart';
//
// class NotificationRepo {
//   NetworkApiService _apiServices = NetworkApiService();
//
//
//
//   Future<ResponseHelper?> getNotificationlist(Map<String, String> headers,) async {
//     try {
//       final String url = "${WebApiConstant.notificationistApiUrl}";
//       ResponseHelper? response = await _apiServices.getGetApiResponse(url, headers, showMessage: false);
//       return response;
//     } catch (e) {
//       return null;
//     }
//   }
//
//   Future<ResponseHelper?> readoneNotification(dynamic data, dynamic headers,String id) async {
//     try {
//       final String url = "${WebApiConstant.readonenotiApiUrl}$id";
//
//       ResponseHelper? response = await _apiServices.getPostApiResponse(url, data, headers);
//       return response;
//     } catch (e) {
//       throw e;
//     }
//   }
//
//   Future<ResponseHelper?> readAllNotification(dynamic data, dynamic headers) async {
//     try {
//       final String url = "${WebApiConstant.readallnotiApiUrl}";
//
//       ResponseHelper? response = await _apiServices.getPostApiResponse(url, data, headers);
//       return response;
//     } catch (e) {
//       throw e;
//     }
//   }
//
//
//
//
//   Future<ResponseHelper?> deleteonenotification(
//       Map<String, String> headers, String id) async {
//     try {
//       final String url = "${WebApiConstant.deleteonenotiApiUrl}$id";
//
//       ResponseHelper? response =
//       await _apiServices.deleteApiResponse(url, headers, showMessage: true);
//       return response;
//     } catch (e) {
//       print("Error fetching challenges: $e");
//       return null;
//     }
//   }
//
//   Future<ResponseHelper?> deleteAllNotification(dynamic data, dynamic headers) async {
//     try {
//       final String url = "${WebApiConstant.deleteallnotiApiUrl}";
//
//       ResponseHelper? response = await _apiServices.getPostApiResponse(url, data, headers);
//       return response;
//     } catch (e) {
//       throw e;
//     }
//   }
//
//
//   Future<ResponseHelper?> unreadNotification(dynamic data, dynamic headers) async {
//     try {
//       final String url = "${WebApiConstant.unreadnotiApiUrl}";
//
//       ResponseHelper? response = await _apiServices.getPostApiResponse(url, data, headers);
//       return response;
//     } catch (e) {
//       throw e;
//     }
//   }
//
//
// }
