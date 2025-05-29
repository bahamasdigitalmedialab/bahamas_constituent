import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class MyProfileProvider with ChangeNotifier{
  TextEditingController countryCodeController = TextEditingController();
  File? _image;
  File? get image => _image;
  String? areaName;
  List areaNameList = ["Jaipur","Nagour","Ajmer"];

  void selectArea(String area){
    areaName = area;
    notifyListeners();
  }
  Future getImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      _image = File(pickedFile.path);
    } else {
      _image = null;
      debugPrint('No Image selected');
    }
    notifyListeners();
  }

  bool isNotification = true;
  void updateNotification(bool notificationStatus){
    isNotification = notificationStatus;
    notifyListeners();
  }
}