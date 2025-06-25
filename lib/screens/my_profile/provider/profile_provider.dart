// profile_provider.dart
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../data/services/repository/mpteam_repo.dart';
import '../../../data/services/repository/profile_repo.dart';
import '../../../data/services/storage/local_config.dart';
import '../../../main.dart';
import '../../../utils/utils.dart';
import '../model/profile_model.dart';


class ProfileProvider with ChangeNotifier {
  final ProfileRepo profileRepo = ProfileRepo();

  TimeOfDay selectedTime = const TimeOfDay(hour: 18, minute: 0); // 06:00 AM
  TimeOfDay workInSelected = const TimeOfDay(hour: 09, minute: 0); // 10:00 AM
setInTime(String value){
  workInController.text = value;
  notifyListeners();
}
setOutTime(String value){
  workOutController.text = value;
  workOut = value;
  notifyListeners();
}
  UserModel? _profile;
  UserModel? get profile => _profile;
  String? _mpId;

  String? get mpId => _mpId;

  String bio = "";
  String countryCode = "";
  String workIn = "";
  String workOut = "";
  // String get workOutTime => workOut;
  String profileImage  = "";



  // late String originalBio;
  // late String originalWorkIn;
  // late String originalWorkOut;
  // late String originalMobileNumber;
  // late String originalCountryCode;
  setProfileFields(){
    // bioController.text = "";
    // originalBio = profile?.data.bio ?? "";
    // originalWorkIn = profile?.data.working_in ?? "";
    // originalWorkOut = profile?.data.working_out ?? "";
    // originalMobileNumber = profile?.data.mobileNumber ?? "";
    // originalCountryCode = profile?.data.countryCode ?? "";
    bioController.text = _profile?.bio ?? "N/a";
fullNameCController.text = _profile?.name ?? "N/a";
  emailController.text = _profile?.email ?? "N/a";
  phoneNumberController.text = _profile?.mobileNumber ?? "";
  workInController.text = _profile?.working_in ?? "";
  countryCodeController.text =_profile?.countryCode  ?? "";
    workOutController.text = _profile?.working_out ?? "";
  countryCode = _profile?.countryCode  ?? "";
  // workIn = _profile?.data.working_in  ?? "";
  // workOut = _profile?.data.working_out  ?? "";
  profileImage = _profile?.image  ?? "";
  notifyListeners();
}

  TextEditingController fullNameCController = TextEditingController();
  TextEditingController workInController = TextEditingController();
  TextEditingController workOutController = TextEditingController();
  TextEditingController bioController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController countryCodeController = TextEditingController();
  String? areaName;
  List areaNameList = ["Jaipur", "Nagour", "Ajmer"];


 bool _isLoading = false;
 bool get isLoading => _isLoading;
setLoading(bool value){
  _isLoading = value;
  notifyListeners();
}
  Future<void> updateProfile(BuildContext context) async{
    final Map<String, dynamic> updateData = {};
    // setProfileFields();
    if(fullNameCController.text.isEmpty){
      Utils.greenToastMessage("please Enter Your Full Name");

    }
    if(emailController.text.isEmpty){
      Utils.greenToastMessage("please Enter Your Email");

    }
    if(bioController.text.isEmpty){
      Utils.greenToastMessage("please Enter Bio");

    }
  if(countryCodeController.text.isEmpty) {
    Utils.greenToastMessage("please Select Your Country Code");
  }

  if(phoneNumberController.text.isEmpty){
    Utils.greenToastMessage("please Enter Your Mobile Number");

  }  if(workInController.text.isEmpty && workOutController.text.isEmpty){
    Utils.greenToastMessage("please Select WorkIn-WorkOut Time");

  }


    setLoading(true);
    Map<String, dynamic> data = {
      "bio" : bioController.text.trim(),
      "working_in": workInController.text.trim(),
      "working_out" : workOutController.text.trim(),
      "mobile_number" : phoneNumberController.text.trim(),
      "country_code": countryCodeController.text.trim(),

    };
    final result = await ProfileRepo().updateProfile(data);
    if(result != null && result.status){
      setLoading(false);
      fetchProfile();
      Utils.greenToastMessage("Profile Updated Successfully");
    }
    else {
      Utils.toastMessage("error updating Profile");
      // setLoading(false);

    }
    setLoading(false);
notifyListeners();
  }
 void selectArea(String area) {
    areaName = area;
    notifyListeners();
  }
  bool isNotification = true;
  void updateNotification(bool notificationStatus) {
    isNotification = notificationStatus;
    notifyListeners();
  }

  // image picker handle
  XFile? imagePath;
  XFile? uploadImagePath;
  Future<void> getImageCamera(BuildContext context) async {
    Navigator.of(context).pop();
    final ImagePicker picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      imagePath = image;
      notifyListeners();
    }
  }

  Future<void> getImageGallery(BuildContext context) async {
    Navigator.of(context).pop();
    final ImagePicker picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    debugPrint("image >>>>>>>>>>>> : $image");
    if (image != null) {
      imagePath = image;
      debugPrint("image pick >>>>>>>>>>>>>>> $imagePath");
      notifyListeners();
    }
  }

  Future<void> getUploadGallery(BuildContext context) async {
    final ImagePicker picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    debugPrint("image >>>>>>>>>>>> : $image");
    if (image != null) {
      uploadImagePath = image;
      debugPrint("image pick >>>>>>>>>>>>>>> $imagePath");
      notifyListeners();
    }
  }
  void clearImage() {
    imagePath = null;
    notifyListeners();
  }
  Future<void> fetchProfile() async {
    final result = await profileRepo.fetchProfileData();
    log("fetchprofile status & message - status code ==> ${result?.status} ${result?.message} ${result?.statusText}");
    if (result != null && result.message == "ProfileGet") {
      _profile = UserModel.fromJson(result.body['data']);
      notifyListeners();
    }


  }

}