// profile_provider.dart
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:bahamas_constituent/components/bahamas_button.dart';
import 'package:bahamas_constituent/utils/routes/navigator_service.dart';
import 'package:bahamas_constituent/utils/routes/routes.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../data/services/api/api_constants.dart';
import '../../../data/services/repository/profile_repo.dart';
import '../../../data/services/storage/local_config.dart';
import '../../../main.dart';
import '../../../utils/app_imports.dart' as http;
import '../../../utils/utils.dart';
import '../model/profile_model.dart';

class ProfileProvider with ChangeNotifier {
  final ProfileRepo profileRepo = ProfileRepo();
  String location = "";
  locationSet(String value) {
    location = value;
    notifyListeners();
  }

  TimeOfDay selectedTime = const TimeOfDay(hour: 18, minute: 0); // 06:00 AM
  TimeOfDay workInSelected = const TimeOfDay(hour: 09, minute: 0); // 10:00 AM
  setInTime(String value) {
    workInController.text = value;
    notifyListeners();
  }

  setOutTime(String value) {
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
  String profileImage = "";
  String selectedGender = "";
  List<String> Interests = [];
  List<String> selectedMultiRole = [];

  setGenderValue(String value) {
    selectedGender = value;
    log("this is selected value: $value");
    notifyListeners();
  }

  // late String originalBio;
  // late String originalWorkIn;
  // late String originalWorkOut;
  // late String originalMobileNumber;
  // late String originalCountryCode;
  setProfileFields() {
    fullNameCController.text = _profile?.name ?? "N/a";
    emailController.text = _profile?.email ?? "N/a";
    dobController.text = _profile?.dob;
    selectedGender = (_profile?.gender)!;
    // Interests= (_profile?. ?? null)!;
    profileImage = _profile?.image ?? "";
    Interests = _profile?.interests ?? [];
    notifyListeners();
  }

  TextEditingController fullNameCController = TextEditingController();
  TextEditingController dobController = TextEditingController();
  TextEditingController workInController = TextEditingController();
  TextEditingController workOutController = TextEditingController();
  TextEditingController interestController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController countryCodeController = TextEditingController();
  String? areaName;
  List areaNameList = ["Jaipur", "Nagour", "Ajmer"];

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  bool _isButtonLoading = false;
  bool get isButtonLoading => _isButtonLoading;
  setButtonLoading(bool value) {
    _isButtonLoading = value;
    notifyListeners();
  }

  Future<void> updateProfile(BuildContext context) async {
    final Map<String, dynamic> updateData = {};
    // setProfileFields();
    if (fullNameCController.text.isEmpty) {
      Utils.toastMessage("please Enter Your Full Name");
    } else if (emailController.text.isEmpty) {
      Utils.toastMessage("please Enter Your Email");
    } else if (selectedGender.isEmpty) {
      Utils.toastMessage("please Select Your Gender");
    } else if (dobController.text.isEmpty) {
      Utils.toastMessage("please Select Your DOB");
    } else {
      setButtonLoading(true);
      Map<String, dynamic> data = {
        "name": fullNameCController.text,
        "email": emailController.text,
        "dob": dobController.text,
        "gender": selectedGender,
        if (selectedMultiRole.isNotEmpty) "interests": selectedMultiRole,

        // "bio" : bioController.text.trim(),
        // "working_in": workInController.text.trim(),
        // "working_out" : workOutController.text.trim(),
        // "mobile_number" : phoneNumberController.text.trim(),
        // "country_code": countryCodeController.text.trim(),
      };
      final result = await ProfileRepo().updateProfile(data);
      if (result != null && result.status) {
        setButtonLoading(false);
        fetchProfile();
        Navigator.pushReplacementNamed(
          NavigatorService.navigatorKey.currentContext!,
          AppRoutes.myProfile,
        );
        Utils.greenToastMessage("Profile Updated Successfully");
      } else {
        setButtonLoading(false);
        Utils.toastMessage("error updating Profile");
        // setLoading(false);
      }
      setButtonLoading(false);
      notifyListeners();
    }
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

  Future<void> updateUserToFirestore(String image) async {
    log("save to firestore called");
    final userId = sp?.getString(LocalConfig.userId);
    log("this is instance ${FirebaseFirestore.instance.collection('users')}");
    FirebaseFirestore.instance.collection('users').doc(userId).update({
      'image': image,
    });
  }

  // image picker handle
  XFile? imagePath;
  XFile? uploadImagePath;
  Future<ApiResponseImage> uploadProfileImage(File imageFile) async {
    // final authProvider = AuthenticationProvider();
    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse(BhamasaApiConstant.uploadImage),
      );

      // Add headers
      request.headers.addAll({
        "Content-Type": "multipart/form-data",
        "Connection": "Keep-Alive",
      });

      // Add the image file
      request.files.add(
        await http.MultipartFile.fromPath(
          'file', // should match API's expected field name
          imageFile.path,
        ),
      );

      // Add the 'type' field (if needed)
      request.fields['type'] = 'image'; // Send request
      final response = await request.send();
      final responseData = await response.stream.bytesToString();
      if (response.statusCode == 200) {
        final jsonRes = json.decode(responseData);
        // ✅ Extract image URL from result array
        final String? imageUrl =
            (jsonRes['result'] as List).isNotEmpty
                ? jsonRes['result'][0]
                : null;
        log("this is log ${response.statusCode.toString()} $imageUrl");
        if (jsonRes['status'] == true && imageUrl != null) {
          // ✅ Update the provider with the uploaded image URL
          // context.read<AuthenticationProvider>().setUploadedImageUrl(imageUrl);
          // sp?.putString(LocalConfig.profileImage, imageUrl);
          // final profileImage =  sp?.getString(LocalConfig.profileImage);
          updateProfileImage(imageUrl);

          // authProvider.setUploadedImageUrl(imageUrl);
          return ApiResponseImage.fromJson({
            'status': true,
            'message': jsonRes['message'] ?? 'Image updated successfully',
          });
        } else {
          return ApiResponseImage.fromJson({
            'status': false,
            'message': jsonRes['message'] ?? 'Image upload failed',
          });
        }
      } else {
        final jsonRes = json.decode(responseData);
        return ApiResponseImage.fromJson({
          'status': false,
          'message': jsonRes['message'] ?? 'Image update failed',
        });
      }
    } catch (e) {
      return ApiResponseImage.fromJson({
        'status': false,
        'message': 'Network error: $e',
      });
    }
  }

  Future<void> updateProfileImage(String imageUrl) async {
    setLoading(true);
    Map<String, dynamic> data = {"image": imageUrl};
    final result = await ProfileRepo().updateProfile(data);
    if (result != null && result.status) {
      setLoading(false);
      updateUserToFirestore(imageUrl);
      Utils.greenToastMessage("Profile Image Updated Successfully");
      // Navigator.pop(navKey.currentContext!);
      fetchProfile();
      notifyListeners();
    } else {
      Utils.toastMessage("error updating Profile Image");
      // setLoading(false);
      setLoading(false);
    }
    notifyListeners();
  }

  Future<void> getImageGallery(BuildContext context) async {
    final ImagePicker picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      final file = File(image.path);

      // Show preview dialog
      final shouldUpload = await showDialog<bool>(
        context: NavigatorService.navigatorKey.currentContext!,
        barrierDismissible: false,
        builder: (dialogContext) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Preview image
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.file(
                    file,
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Cancel button
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(dialogContext).pop(false); // return false
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey,
                      ),
                      child: const Text(
                        "Cancel",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),

                    // Upload button
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(dialogContext).pop(true);
                        // return true
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                      ),
                      child: Text(
                        "Upload",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      );
      if (shouldUpload == true) {
        uploadProfileImage(file);
        debugPrint("Image uploaded >>> ${file.path}");
        notifyListeners();
      }
    }
  }

  Future<void> getImageCamera(BuildContext context) async {
    // Navigator.of(context).pop();
    final ImagePicker picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.camera);
    debugPrint("image >>>>>>>>>>>> : $image");
    if (image != null) {
      imagePath = image;
      final file = File(image.path);
      uploadProfileImage(file);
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
    setLoading(true);
    final result = await profileRepo.fetchProfileData();
    log(
      "fetchprofile status & message - status code ==> ${result?.status} ${result?.message} ${result?.statusText}",
    );
    if (result?.message == "Profile Fetched Successfully") {
      _profile = UserModel.fromJson(result?.body['data']);
      sp?.putString(LocalConfig.userId, _profile!.id);
      notifyListeners();
    } else {
      setLoading(false);
      Utils.toastMessage("Failed To Load Profile");
    }
    notifyListeners();
  }
}

class ApiResponseImage {
  final dynamic status;
  final dynamic statusText;
  final dynamic user;
  final String? message;

  ApiResponseImage({
    required this.status,
    this.user,
    this.statusText,
    this.message,
  });

  factory ApiResponseImage.fromJson(Map<String, dynamic> json) {
    return ApiResponseImage(
      status: json['status'],
      statusText: json['statusText'],
      user: json['token'],
      message: json['message'],
    );
  }
}
