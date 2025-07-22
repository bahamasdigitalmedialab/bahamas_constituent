import 'dart:convert';
import 'dart:developer';
import 'package:bahamas_constituent/data/services/repository/event_repo.dart';
import 'package:bahamas_constituent/data/services/repository/issue_repo.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';
import '../../../utils/app_imports.dart' as http;
import '../../event_calender/models/category_model.dart';
import '../models/issue_detail_model.dart';
import '../models/issue_report_model.dart';

class IssueProvider extends ChangeNotifier {
TextEditingController titleController = TextEditingController();
TextEditingController descriptionController = TextEditingController();
TextEditingController locationController = TextEditingController();
final  venueController = TextEditingController();


List<Category> _categories = [];
List<Category> get categories => _categories;
List<String> get categoryIds {
  return _categories.map((constituency) => constituency.id).toList();
}
String category = "";
String categoryId = "";

List<String> get categoryNames {
  return _categories.map((constituency) => constituency.name).toList();
}
void changeCategory(String categoryS, catId) {
  category = categoryS;
  categoryId = catId;
  notifyListeners();
}
String startDate = "";
String endDate = "";
setFilterStartEndDate(String start , String end){
  startDate = start;
  endDate= end;
  log("this is filtered start and end date $startDate $endDate");
  notifyListeners();
}
void clearFilterQuery() {
  startDate = "";
  endDate = "";
  _selectedCategory = "";
  // filterSelectedDate == null; // If you're using this
  filterReports(); // Re-run filtering logic to reset
  notifyListeners();
}
Future<void> fetchCategoryList() async {
  final issueRepo = IssueRepo();
  setLoading(true);
  final response = await issueRepo.fetchCategoryList();
  if (response != null && response.status) {
    _categories = response.data;
    setLoading(false);
    log("this is constituecies list length ${_categories.length.toString()}");
  }
  setLoading(false);
}


String venue = "";
String latitude = "";
String longitude = "";

void setLocation(String lat, String lng, String name) {
  venueController.text = name;
  venue = name;
  latitude = lat;
  longitude = lng;
  notifyListeners();
}
setVenueController(String value){
  venueController.text = value;
  notifyListeners();
}

clearVenueData(){
  venueController.text = "";
  venueController.clear;
  venue == "";
  uploadImagePath = null;
  notifyListeners();

}

  bool isLoading = false;
  bool isAnonymous = false;
  setIsAnonymous(){
    isAnonymous = !isAnonymous;
    // isAnonymous = value;
    notifyListeners();
  }
  setLoading(bool value){
    isLoading = value;
    notifyListeners();
  }

String _selectedCategory = "";
String get selectedCategory => _selectedCategory;
setSelectedCategory(String value){
  _selectedCategory = value;
  notifyListeners();
}
final TextEditingController queryController = TextEditingController();
void filterIssues(String query) {
  if (_issueList == null) return;

  if (query.isEmpty) {
    _filteredIssueList = _issueList; // Reset to all issues
  } else {
    final docs = _issueList!.docs;

    final filteredList = docs?.where((issue) {
      final idMatch = issue.titleId.toLowerCase().contains(query.toLowerCase());
      final titleMatch = issue.title.toLowerCase().contains(query.toLowerCase());
      final statusMatch = issue.status.toLowerCase().contains(query.toLowerCase());
      final reportedBy = issue.reportedByName.toLowerCase().contains(query.toLowerCase());
      final descMatch = issue.description.toLowerCase().contains(query.toLowerCase());

      return idMatch || titleMatch || descMatch || statusMatch || reportedBy;
    }).toList();

    _filteredIssueList = IssueReportData(
        docs: filteredList,
        totalDocs: filteredList!.length,
        limit: _issueList!.limit,
        page: _issueList!.page,
        totalPages: _issueList!.totalPages,
        pagingCounter: _issueList!.pagingCounter,
        hasPrevPage: _issueList!.hasPrevPage,
        hasNextPage: _issueList!.hasNextPage,
        prevPage: _issueList!.prevPage,
        nextPage: _issueList!.nextPage,
      );
    notifyListeners();

  }

  notifyListeners();
}


  IssueReportData? _issueList;
  IssueReportData? _filteredIssueList;
  IssueReportData? get filteredIssueList => _filteredIssueList;
  IssueReportData? get issueList => _issueList;
  IssueDetail? issueDetail;
File? imageFile;
setImageFile(File file ){
  imageFile = file;
  notifyListeners();
}
XFile? uploadImagePath;
String uploadImageUrl = "";
setimageUrl(String value){
  uploadImageUrl = value;
  log("Image Uploaded url $uploadImageUrl");
  notifyListeners();
}
bool isImageLoading = false;

setImageLoading(bool value){
  isImageLoading = value;
  notifyListeners();
}
  Future<void> pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    // final eventRepo = EventRepository();
    if (pickedFile != null) {
      final file = File(pickedFile.path);
      uploadImagePath = pickedFile;

      log("📷 Selected file: $file");
      log("📂 File path: ${file.path}");

      // setState(() {
      //   _imageFile = file;
      // });


      // Call the repository to upload the image

      ThreadResponse response = await uploadImage(file);
      response= response;
      if(response.status == "true"){
        setImageFile(file);
        log("file uploaded successfully");
      }
      // Print full response for debugging
      setImageFile(file);

      log("✅ Status: ${response.status}");
      log("📝 Message: ${response.statusText}");
      notifyListeners();
    } else {
      log('⚠️ No image selected.');
    }
    notifyListeners();

  }

clearUploadedImage() async {
  uploadImagePath == null;
  uploadImageUrl == "";
  if (uploadImagePath != null) {
    final file = File(uploadImagePath!.path);
    if (await file.exists()) {
      await file.delete();
    }
    uploadImagePath = null;
  }
  // notifyListeners();
  log("this is path ${uploadImagePath?.path}");
}
Future<ThreadResponse> uploadImage(File imageFile) async {
  setImageLoading(true);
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
    request.files.add(await http.MultipartFile.fromPath(
      'file', // should match API's expected field name
      imageFile.path,
    ));

    // Add the 'type' field (if needed)
    request.fields['type'] = 'image';

    // Send request
    final response = await request.send();
    final responseData = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      final jsonRes = json.decode(responseData);
      // setImageLoading(false);

      // ✅ Extract image URL from result array
      final String? imageUrl = (jsonRes['result'] as List).isNotEmpty
          ? jsonRes['result'][0]
          : null;
      log("this is log ${response.statusCode.toString() } $imageUrl");
      if (jsonRes['status'] == true && imageUrl != null) {
        setImageLoading(false);

        // ✅ Update the provider with the uploaded image URL
        // context.read<AuthenticationProvider>().setUploadedImageUrl(imageUrl);
        sp?.putString(LocalConfig.uploadedImage, imageUrl);
          setimageUrl(imageUrl);
          // authProvider.setUploadedImageUrl(imageUrl);
        return ThreadResponse.fromJson({
          'status': true,
          'message': jsonRes['message'] ?? 'Image updated successfully',
        });
      } else {
        setImageLoading(false);

        return ThreadResponse.fromJson({
          'status': false,
          'message': jsonRes['message'] ?? 'Image upload failed',
        });
      }
    } else {
      setImageLoading(false);

      final jsonRes = json.decode(responseData);
      return ThreadResponse.fromJson({
        'status': false,
        'message': jsonRes['message'] ?? 'Image update failed',
      });
    }
  } catch (e) {
    setImageLoading(false);

    return ThreadResponse.fromJson({
      'status': false,
      'message': 'Network error: $e',
    });
  }
}

final IssueRepo issueRepo = IssueRepo();
  String getTimeAgoShort(String? startDate, String? completeDate) {
    if (startDate == null || startDate.isEmpty) return "Unknown";

    try {
      final parsedstartDate = DateTime.parse(startDate);
      final parsedCompleteDate = DateTime.parse(completeDate!);

      final now = DateTime.now();
      final diff = parsedCompleteDate.difference(parsedstartDate);

      if (diff.inDays >= 1) {
        int days = diff.inDays;
        return "$days ${days == 1 ? 'day' : 'days'}";
      } else if(diff.inMinutes >= 60){
        int hours = diff.inHours;
        return "$hours ${hours == 1 ? 'hour' : 'hours'} ";
      }else {
        int minutes = diff.inMinutes;
        return "$minutes ${minutes == 1 ? 'minute' : 'minutes'} ";
      }

    } catch (e) {
      return "Invalid date";
    }
  }

  clearController(){
    titleController.clear();
    descriptionController.clear();
    locationController.clear();
    category == '';
    categoryId == "";
    uploadImagePath?.path == "";
    uploadImagePath?.name == "";
    isAnonymous = false;
    notifyListeners();

  }
//   void filterReports() {
//   if (_issueList == null) return;
//
//   if (selectedCategory.isEmpty || selectedCategory == "All") {
//     _filteredIssueList = _issueList; // Reset to all issues
//
//   } else {
//     log("filter issues");
//     final docs = _issueList!.docs;
//
//     final filteredList = docs?.where((issue) {
//
//       if(selectedCategory ==  "Received"){
//         log("this is selected issue $selectedCategory");
//
//         final idMatch = issue.status.toLowerCase().contains("open");
//         return idMatch;
//       }
//       else{
//       final idMatch = issue.status.toLowerCase().contains(selectedCategory.toLowerCase());
//       return idMatch;}
//     }).toList();
//     _filteredIssueList = IssueReportData(
//         docs: filteredList,
//         totalDocs: filteredList!.length,
//         limit: issueList!.limit,
//         page: issueList!.page,
//         totalPages: issueList!.totalPages,
//         pagingCounter: issueList!.pagingCounter,
//         hasPrevPage: issueList!.hasPrevPage,
//         hasNextPage: issueList!.hasNextPage,
//         prevPage: issueList!.prevPage,
//         nextPage: issueList!.nextPage,
//       );
// notifyListeners();
//   }
//
//   notifyListeners();
// }
  void filterReports() {
    if (_issueList == null) return;

    // If no filters, reset to all issues
    if ((selectedCategory.isEmpty || selectedCategory == "All") &&
        (startDate == null || startDate == "") &&
        (endDate == null || endDate == "")) {
      _filteredIssueList = _issueList;
      notifyListeners();
      return;
    }

    final docs = _issueList!.docs;

    final filteredList = docs?.where((issue) {
      // Parse issue date
      final issueDateStr = changeDateYMD(issue.dateReported); // Format: "YYYY-MM-DD"
      final issueDate = DateTime.tryParse(issueDateStr);
      if (issueDate == null) return false;

      // Date range filtering
      bool dateMatch = true;

      final selectedStartDate = startDate != "" && startDate.isNotEmpty
          ? DateTime.tryParse(startDate)
          : null;
      final selectedEndDate = endDate != "" && endDate.isNotEmpty
          ? DateTime.tryParse(endDate)
          : null;
      if (selectedStartDate != null || selectedEndDate != null) {
        if (selectedStartDate != null && issueDate.isBefore(selectedStartDate)) {
          dateMatch = false;
        }

        if (selectedEndDate != null && issueDate.isAfter(selectedEndDate)) {
          dateMatch = false;
        }
      }

      // Category filtering
      bool categoryMatch = true;
      if (selectedCategory.isNotEmpty && selectedCategory != "All") {
        final statusToCheck = selectedCategory.toLowerCase() == 'received'
            ? "open"
            : selectedCategory.toLowerCase();
        categoryMatch = issue.status.toLowerCase().contains(statusToCheck);
      }

      // If category is "All", only check date
      if (selectedCategory == "All") {
        return dateMatch;
      }

      // Otherwise, check both category and date
      return categoryMatch && dateMatch;
    }).toList();

    _filteredIssueList = IssueReportData(
      docs: filteredList,
      totalDocs: filteredList?.length ?? 0,
      limit: _issueList!.limit,
      page: _issueList!.page,
      totalPages: _issueList!.totalPages,
      pagingCounter: _issueList!.pagingCounter,
      hasPrevPage: _issueList!.hasPrevPage,
      hasNextPage: _issueList!.hasNextPage,
      prevPage: _issueList!.prevPage,
      nextPage: _issueList!.nextPage,
    );

    notifyListeners();
  }
  Future<ResponseHelper?> fetchIssueList() async {
    setLoading(true);
  final response  = await issueRepo.fetchIssueList();

  if(response?.status || response?.message == "List"){
    log("this is response status ${response?.status} and this is body ${response?.body['data']} and status text ${response?.statusText}");
    setLoading(false);
// issueList = response?.body['data'];
    _issueList = IssueReportData.fromJson(response?.body['data']);
    _filteredIssueList = IssueReportData.fromJson(response?.body['data']);
notifyListeners();

         }else {
           setLoading(false);
           Utils.toastMessage("Failed to Load Issue list");
         }
notifyListeners();
return null;
  }
  Future<ResponseHelper?> fetchIssueDetail(String issueId) async {
    setLoading(true);
  final response  = await issueRepo.fetchIssueDetail(issueId);
    log("this is response status ${response?.status} and this is body $issueDetail and status text ${response?.statusText}");

  if(response?.status == 200 || response?.statusText == "SUCCESS"){
    // log("this is response status ${response?.status} and this is body ${response?.body['data']} and status text ${response?.statusText}");
    setLoading(false);

// issueList = response?.body['data'];

    issueDetail = IssueDetail.fromJson(response?.body['data']);


notifyListeners();
  }else {
    setLoading(false);
    Utils.toastMessage("Failed To load Issue Detail");
  }
  return null;
  }
  Future<ResponseHelper?> createIssue() async {
    setLoading(true);
    Map<String , dynamic> data = {
      "title": titleController.text,
      "category_id" : categoryId,
      "description": descriptionController.text,
      "location": venueController.text,
      "is_anonymous": isAnonymous,
      "attachments": uploadImageUrl,
    };
  final response  = await issueRepo.createIssue(data);
    log("this is response status ${response?.status} and this is body $issueDetail and status text ${response?.statusText}");

  if(response?.status == 200 || response?.statusText == "SUCCESS"){
    // log("this is response status ${response?.status} and this is body ${response?.body['data']} and status text ${response?.statusText}");
    setLoading(false);
final id = response?.body["data"]["title_id"];
log("Issue Id in create Issue $id");
// issueList = response?.body['data'];
Utils.greenToastMessage("SuccessFully Reported Issue");
    Navigator.popAndPushNamed(NavigatorService.navigatorKey.currentContext!,AppRoutes.submissionConfirmationScreen,
    arguments: {
      "issueTitleId" : id
        }
    ).then((value) {
      clearController();
      clearUploadedImage();
      clearVenueData();
      fetchIssueList();
      notifyListeners();
    },);
    // issueDetail = IssueDetail.fromJson(response?.body['data']);


notifyListeners();
  }else {
    setLoading(false);
    Utils.toastMessage("Failed To Create Issue");
  }
  return null;
  }
}

class ThreadResponse {
  final dynamic status;
  final String statusText;
  final int exeTime;

  ThreadResponse({
    required this.status,
    required this.statusText,

    required this.exeTime,
  });

  factory ThreadResponse.fromJson(Map<String, dynamic> json) {
    return ThreadResponse(
      status: json['status'] ?? 404,
      statusText: json['statusText'] ?? "",

      exeTime: json['exeTime'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': statusText,
      'exeTime': exeTime,
    };
  }
}