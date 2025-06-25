import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../../screens/terms_and_policies/term_model.dart';
import '../../../utils/utils.dart';
import '../api/api_constants.dart';


class TermRepo {

  Future<ContentModel?> getContent(String slug) async {
    final url = Uri.parse(BhamasaApiConstant.termContent + slug);
    final sp = await SharedPreferences.getInstance();
    final headers = {
      "Content-Type": "application/json",
      // "Authorization": "Bearer $token",
    };
    try {
      // final response1 = await apiServices.getGetApiResponse(url1, headers);
      // log("this is new response ==> ${response1?.body}");
      final response = await http.get(url, headers: headers);
      final jsonResponse = jsonDecode(response.body);
      if (response.statusCode == 200 && jsonResponse['status']) {
        return ContentModel.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to fetch content");
        return null;
      }
    } catch (e) {
      print("Error fetch content: $e");
      Utils.toastMessage("An error occurred while fetch content");
      return null;
    }
  }

}