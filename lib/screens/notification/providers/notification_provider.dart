import 'dart:developer';
import 'package:bahamas_constituent/data/services/repository/notification_repository.dart';
import 'package:flutter/material.dart';
import '../../../data/services/storage/local_config.dart';
import '../../../main.dart';
import '../../../utils/utils.dart';
import '../models/NotificationListModel.dart';
class NotificationProvider with ChangeNotifier {
  final NotificationRepo notiRepo = NotificationRepo();
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(bool value){
    _isLoading = false;
  }  bool _isButtonLoading = false;
  bool get isButtonLoading => _isButtonLoading;
  setButtonLoading(bool value){
    _isButtonLoading = false;
  }
  NotificationListData? _notificationGroups;
  NotificationListData? get groupedNotifications => _notificationGroups;
  bool isNotification = true;
  void updateNotification(bool notificationStatus) {
    isNotification = notificationStatus;
    notifyListeners();
  }
  Future<void> fetchNotifications() async {
setLoading(true);

    final response = await notiRepo.NotificationList();


log("Successfully Fetch Notification List Response Result => ${response?.status} & Response Status => ${response?.statusText}");

    if (response?.status && response?.statusText == "SUCCESS" ) {
      setLoading(false);
      _notificationGroups = NotificationListData.fromJson(response?.body['data']);
    } else {
       setLoading(false);
      // _notificationGroups = [];
    }

    notifyListeners();
  }
  Future<void> readNotification({String? notificationId = ""}) async {
setLoading(true);

    final response = await NotificationRepo().ReadNotification(notificationId!);

log("Successfully Read Notifications => Response Result => ${response?.status} & Response Status => ${response?.statusText}");


    if (response?.status && response?.statusText == "SUCCESS") {
      setLoading(false);
      Utils.greenToastMessage(response?.message ?? "All Notification Read Successfully");
      fetchNotifications();
    } else {
       setLoading(false);
      Utils.toastMessage(response?.message ?? "Failed to Read Notification");


    }

    notifyListeners();
  }
  Future<void> unReadNotification({String? notificationId = ""}) async {
setLoading(true);

    final response = await NotificationRepo().unReadNotification(notificationId!);

log("Failed to Read All Notification => Response Result => ${response?.status} & Response Status => ${response?.statusText}");
    if (response?.status && response?.statusText == "SUCCESS") {
      setLoading(false);
      Utils.greenToastMessage(response?.message ??"All Notification Read Successfully");
      fetchNotifications();
     } else {
       setLoading(false);
    }

    notifyListeners();
  }
  Future<void> deleteNotification({String? notificationId = ""}) async {
    setLoading(true);
    final response = await NotificationRepo().deleteNotification(notificationId!);
    log("Successfully Read All Notification => Response Result => ${response?.status} & Response Status => ${response?.statusText}");
    if (response?.status && response?.statusText == "SUCCESS") {
      setLoading(false);
      Utils.greenToastMessage(response?.message ??"Notification Deleted Read Successfully");
      fetchNotifications();
    } else {
       setLoading(false);
    }
    notifyListeners();
  }
  // bool? noti = sp?.getBool(LocalConfig.notiOnOff);
  // bool? get notiValue => sp?.getBool(LocalConfig.notiOnOff);
  // bool? isNotification = notiValue;

  // void updateNotification(bool notificationStatus) {
  //   isNotification = notificationStatus;
  //   notifyListeners();
  // }
  Future<void> turnOnOff() async {
setLoading(true);

    final response = await NotificationRepo().turnOnOff();


log("Successfully Read All Notification => Response Result => ${response?.status} & Response Status => ${response?.statusText}");

    if (response?.status) {
      setLoading(false);
      Utils.greenToastMessage(response?.message ?? "Notication Status Changed Successfully",);
      if(response?.message == "Notification turn on successfully"){
        sp?.putBool(LocalConfig.notiOnOff , true);

      }
      if(response?.message == "Notification turn off successfully"){
        sp?.putBool(LocalConfig.notiOnOff , false);
        Utils.greenToastMessage(response?.message ?? "Notification turn off successfully");


      }
      log("Successfully Turn on/Off Notification => Response Result => ${response?.status} & Response Status => ${response?.statusText}");
    } else {
       setLoading(false);
       log("Failed to Turn on/Off Notification => Response Result => ${response?.status} & Response Status => ${response?.statusText}");

    }

    notifyListeners();
  }
}
