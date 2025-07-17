import 'dart:developer';
import 'package:bahamas_constituent/data/services/repository/event_repo.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/eventdetail_model.dart';
import '../models/attendeelist_model.dart';
import '../models/category_model.dart';
import '../models/event_list_model.dart';





class EventProvider extends ChangeNotifier {

  final EventRepo eventRepo = EventRepo();

  final  descriptionController = TextEditingController();
  final  eventTitleController = TextEditingController();
  final  venueController = TextEditingController();
  final  eventDateController = TextEditingController();
  void openMapLocation(double lat, double lng) async {
    // final latu = double.parse(lat);
    // final logi = double.parse(lng);
    log("this is lat and long $lat and $lng");
    final Uri mapUri = Platform.isIOS
        ? Uri.parse('http://maps.apple.com/?q=$lat,$lng')
        : Uri.parse('https://maps.google.com/?q=$lat,$lng');
        // : Uri.parse('https://www.google.com/maps/search/?api=AIzaSyDQ2DCe8qS4qVCkMtRZRnZZ_TF2qq1HSvs&query=$lat,$lng');

    if (await canLaunchUrl(mapUri)) {
      await launchUrl(mapUri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch map URL';
    }
  }


  EventListDocs? _eventListModel;
  EventListDocs? get eventListModel => _eventListModel;
  EventListDocs? _upEventListModel;
  EventListDocs? get upEventListModel => _upEventListModel;
  EventDetails? _eventDetailModel;
  EventDetails? get eventDetailModel => _eventDetailModel;
  AttendeeListModel? _attendeeList;
  AttendeeListModel? get attendeeList => _attendeeList;
  EventListDocs? _upcomingEventList;
  EventListDocs? get upcomingEventList => _upcomingEventList;
  EventListDocs? _completedEventList;
  EventListDocs? get completedEventList => _completedEventList;
  final List<Category> _categories = [];
  List<Category> get categories => _categories;
  List<String> get categoryNames {
    return _categories.map((constituency) => constituency.name).toList();
  }
  String startEndDateTime = "";
  String eventDate = "";
  String eventTime = "";
  String category = "";
  String venue = "";
  String latitude = "";
  String longitude = "";

  void setLocation(String lat, String lng, String name) {
    venue = name;
    latitude = lat;
    longitude = lng;
    notifyListeners();
  }
  setVenueController(String value ){
    venueController.text = value;
    notifyListeners();
  }
  String dateSelected = "";
  String ImageUrl= "";
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  File? imageFile;

  int imageIndex= 0;
  setImageIndex(int value){
    log("index changed: $value");
    imageIndex = value;
    notifyListeners();
  }







void clearFormData(){
  log("clearing form data");
  category = "";
  eventTitleController.clear();
  venue = "";
  venueController.clear();
  eventDateController.clear();
  startEndDateTime = "";
  descriptionController.clear();
  imageFile =  null;


  notifyListeners();
  log("this is selected image address ==> ${imageFile?.path}");
}
  void setStartEndDate(String value,String date, String time){
    startEndDateTime = value;
    eventDate = date;
    eventTime = time;
// eventDateController.text ="$value $date $time";
eventDateController.text =value;
    notifyListeners();
  }

  void setDateSelected(String value){
    dateSelected = value;
    notifyListeners();
  }
  List categoryList = ["General Event","MP’s Public Appearance","Project"];

  void changeCategory(String categoryS) {
    category = categoryS;
    notifyListeners();
  }


  void clearLocation() {
    venue = "";
    latitude = "";
    longitude = "";
    notifyListeners();
  }

setLoading(bool value){
  _isLoading = value;
  notifyListeners();
}

setImageUrl(String url ){
  ImageUrl = url;
  notifyListeners();
}
setImageFile(File file ){
  imageFile = file;
  notifyListeners();
}



//   Future<void> pickImage(ImageSource source) async {
//     final picker = ImagePicker();
//     final pickedFile = await picker.pickImage(source: source);
//     final eventRepo = EventRepository();
//     if (pickedFile != null) {
//       final file = File(pickedFile.path);
//
//       print("📷 Selected file: $file");
//       print("📂 File path: ${file.path}");
//
//       // setState(() {
//       //   _imageFile = file;
//       // });
//
//
//       // Call the repository to upload the image
//
//       ThreadResponse response = await eventRepo.uploadImage(file);
//       response= response;
//       if(response.status == "true"){
//         setImageFile(file);
// log("file uploaded successfully");
//       }
//       // Print full response for debugging
//       setImageFile(file);
//
//       print("✅ Status: ${response.status}");
//       print("📝 Message: ${response.statusText}");
//     } else {
//       print('⚠️ No image selected.');
//     }
//   }

//Create New Event
//   Future<void> createEvent() async {
//     setLoading(true);
//     notifyListeners();
//
//     final prefs = await SharedPreferences.getInstance();
// final title = eventTitleController.text;
// final description = descriptionController.text;
//     final response = await eventRepo.createEvent(title, venue,latitude , longitude, category ,  eventTime,eventDate ,description,);
//     log("response in provider ==> ${response?.status} and status ${response?.statusText}");
//     if(response?.status == 201 && response?.statusText == "SUCCESS"){
//
// sp?.putString(LocalConfig.feedbackEventId, response?.id);
// setLoading(false);
//
//       // _eventListModel = response;
//
//  Utils.greentoastMessage("Event Created Successfully");
// fetchUpcomingEvent().then((value) =>   Navigator.pop(navKey.currentContext!),);
//
//
// clearFormData();
// notifyListeners();
//     } else {
//     Utils.toastMessage("Failed To Create Event");
//     setLoading(false);
//
//     }
//     setLoading(false);
//     notifyListeners();
//
//   }
//
// //
  Future<void> joinLiveEvent(String eventId) async {
    setLoading(true);

    final response = await eventRepo.joinLiveEvent(eventId);
    log("response in provider ==> ${response?.status} and message is ${response?.message}");
    if(response?.status ||response?.statusText == "SUCCESS"){
      setLoading(false);
      Utils.greenToastMessage("SuccessFully Joined Event");
      fetchEventDetail(eventId);
      // Navigator.pop(NavigatorService.navigatorKey.currentContext!);
    }
    else if (response?.message == "You Already joined this event."){
      setLoading(false);
      Utils.toastMessage("You Already joined this event");
    }
    else{
      setLoading(false);
      Utils.toastMessage("Failed To Join Event");

    }
    notifyListeners();
  }
  Future<void> submitRsvp(String key, String eventId) async {
    setbuttonLoading(true);

    final response = await eventRepo.submitRsvp(key, eventId);
    log("response in provider ==> ${response?.status}");
    if(response?.status  || response?.statusText == "SUCCESS"){
      setbuttonLoading(false);
      Utils.greenToastMessage("SuccessFully Submitted RSVP");
      // Navigator.pop(NavigatorService.navigatorKey.currentContext!);
    }
    else {
      setbuttonLoading(false);
      Utils.toastMessage("Failed to Submitted RSVP");
    }
    notifyListeners();
  }

  // Future<void> exportRSVPToExcel(List<Map<String, dynamic>> docs) async {
  //   log("docs data $docs");
  //   final dir = await  getApplicationDocumentsDirectory();
  //   final filePath = "${dir.path}/rsvp_list${docs.length}.xlsx";
  //   log('this is directory $dir $filePath');
  //   // final permission = await Permission.storage.request();
  //   // if (!permission.isGranted) return;
  //   final excel = Excel.createExcel();
  //   final sheet = excel['RSVP List'];
  //   // Add header row
  //   sheet.appendRow([
  //     TextCellValue('S.No'),
  //     TextCellValue('Name'),
  //     TextCellValue('Mobile Number'),
  //     TextCellValue('Email'),
  //     TextCellValue('Verification Status'),
  //     TextCellValue('Status'),
  //     TextCellValue('Bio'),
  //   ]);
  //   // Add data rows
  //   for (int i = 0; i < docs.length; i++) {
  //     final user = docs[i]['user_id'];
  //     sheet.appendRow([
  //       TextCellValue('${i + 1}'),
  //       TextCellValue(user['name'] ?? ''),
  //       TextCellValue('${user['country_code'] ?? ''} ${user['mobile_number'] ?? ''}'),
  //       TextCellValue(user['email'] ?? ''),
  //       TextCellValue(user['Verification_status'] ?? ''),
  //       TextCellValue(docs[i]['status'] ?? ''),
  //       TextCellValue(user['bio'] ?? ''),
  //     ]);
  //   }
  //
  //   final file = File(filePath)
  //     ..createSync(recursive: true)
  //     ..writeAsBytesSync(excel.save()!);
  //   if(filePath.isNotEmpty ){
  //     log("file downloaded");
  //
  //     Utils.actionSnackBar("file Downloaded", SnackBarAction(
  //       label: "Open",
  //       onPressed: () {
  //         OpenFile.open(filePath); // Opens file using open_file package
  //       },
  //     )  ,navKey.currentContext!);
  //   }else {
  //     log("file not downloaded");
  //     Utils.snackBar("File Not Downloaded", navKey.currentContext!);
  //   }
  //   print('Excel saved to: $filePath');
  // }
  // Future<void> getFeedbackListAndExportToExcel(String eventId) async {
  //    String url = 'http://103.189.173.7:7200/api/mp/event/feedback-list/$eventId'; // 🔁 Replace with your real API
  //    final headers = {
  //      "Content-Type": "application/json",
  //      "Authorization": "Bearer ${sp?.getString(LocalConfig.token)?.trim()}",
  //    };
  //
  //   try {
  //
  //     // final permission = await Permission.storage.request();
  //     // if (permission.isGranted == false) {
  //     //   print('Permission denied');
  //     //   return;
  //     // }
  //
  //     final response = await http.get(Uri.parse(url), headers: headers);
  //
  //     if (response.statusCode == 200) {
  //       final jsonData = json.decode(response.body);
  //       final List<dynamic> docs = jsonData['data']['list']['docs'];
  //
  //       final excel = Excel.createExcel();
  //       final sheet = excel['Feedback List'];
  //
  //       // Header
  //       sheet.appendRow([
  //         TextCellValue('S.No'),
  //         TextCellValue('Name'),
  //         TextCellValue('Mobile'),
  //         TextCellValue('Email'),
  //         TextCellValue('Bio'),
  //         TextCellValue('Event Title'),
  //         TextCellValue('Venue'),
  //         TextCellValue('Date'),
  //         TextCellValue('Answers'),
  //       ]);
  //
  //       // Rows
  //       for (int i = 0; i < docs.length; i++) {
  //         final item = docs[i];
  //         final user = item['feedback_by'];
  //         final event = item['event_id'];
  //         final answers = item['answers'] as List;
  //
  //         final answersSummary = answers.map((a) {
  //           final answer = a['answer'];
  //           return answer is List ? answer.join(", ") : answer.toString();
  //         }).join(" | ");
  //
  //         sheet.appendRow([
  //           TextCellValue('${i + 1}'),
  //           TextCellValue(user['name'] ?? ''),
  //           TextCellValue('${user['country_code'] ?? ''} ${user['mobile_number'] ?? ''}'),
  //           TextCellValue(user['email'] ?? ''),
  //           TextCellValue(user['bio'] ?? ''),
  //           TextCellValue(event['title'] ?? ''),
  //           TextCellValue(event['venue'] ?? ''),
  //           TextCellValue(event['date'] ?? ''),
  //           TextCellValue(answersSummary),
  //         ]);
  //       }
  //
  //       final dir = await getExternalStorageDirectory();
  //       final filePath = '${dir!.path}/feedback_list.xlsx';
  //       final file = File(filePath)
  //         ..createSync(recursive: true)
  //         ..writeAsBytesSync(excel.save()!);
  //       if(filePath.isNotEmpty){
  //         print('✅ Feedback Excel saved at: $filePath');
  //
  //         Utils.actionSnackBar("file Downloaded", SnackBarAction(
  //           label: "Open",
  //           onPressed: () {
  //             OpenFile.open(filePath); // Opens file using open_file package
  //           },
  //         )  ,navKey.currentContext!);
  //       }
  //     } else {
  //       print('❌ Failed: ${response.statusCode}');
  //     }
  //   } catch (e) {
  //     print('❗ Error fetching feedback: $e');
  //   }
  // }
bool buttonLoading = false;
  setbuttonLoading(bool value){
    buttonLoading = value;
    notifyListeners();
  }
  // void fetchAndExportRSVP(String eventId) async {
  //
  //   final rsvpList = await getRSVPList(eventId);
  //   if (rsvpList.isNotEmpty) {
  //     await exportRSVPToExcel(rsvpList);
  //   } else {
  //     print('No data found or failed to fetch RSVP list');
  //   }
  // }

//   Future<List<Map<String, dynamic>>> getRSVPList(String eventId) async {
//     // String url = 'http://103.189.173.7:7200/api/mp/event/RSVP-list/$eventId'; // Replace with your real API
//     String url = 'http://103.189.173.7:7200/api/mp/event/RSVP-list/$eventId'; // Replace with your real API
//     final headers = {
//       "Content-Type": "application/json",
//       "Authorization": "Bearer ${sp?.getString(LocalConfig.token)?.trim()}",
//     };
//     setbuttonLoading(true);
//     try {
//       final response = await http.get(Uri.parse(url), headers: headers);
//
//       if (response.statusCode == 200) {
//         final Map<String, dynamic> data = json.decode(response.body);
//         final List<dynamic> docs = data['data']['list']['docs'];
//         log("this is docs data ${docs.toString()}");
// setbuttonLoading(false);
// print("this is data from docs ${docs.cast<Map<String, dynamic>>()}");
//         return docs.cast<Map<String, dynamic>>();
//       } else {
//         setbuttonLoading(false);
//
//         print('Failed to fetch RSVP list: ${response.statusCode}');
//         return [];
//       }
//     } catch (e) {
//       setbuttonLoading(false);
//       print('Error fetching RSVP list: $e');
//       return [];
//     }
//   }
//   Future<void> fetchAttendeeList(String eventId) async {
//
//       // setLoading(true);
//       final response = await eventRepo.fetchAttendeeList(eventId);
//       log("this is attendee provider response ${response?.status}");
//       if (response?.status == 200) {
//
// _attendeeList = response;
// notifyListeners();
// // setLoading(false);
//
//       }
//       else {
//
//
//         Utils.toastMessage("failed to Load Attendees List");
//       }
//     // setLoading(false);
//
//   }
//   Future<void> fetchCategoryList() async {
//     // final eventRepo = EventRepository();
// setLoading(true);
//       final response = await eventRepo.fetchCategoryList();
//       if (response != null && response.status) {
//
// _categories = response.data;
// setLoading(false);
// log("this is constituecies list length ${_categories.length.toString()}");
//       }
//     setLoading(false);
//
//   }

// Fetch Events
  Future<void> fetchEventDetail(String eventDetail) async {
  setLoading(true);
  // final eventRepo = EventRepository();
  final response = await eventRepo.fetchEventDetails(eventDetail);
  log("response in fetch event Detail Provider ==> ${response?.status}");
  if(response?.status && response?.statusText == "SUCCESS" ){
    setLoading(false);
    _eventDetailModel = EventDetails.fromJson(response?.body["data"]);
    notifyListeners();
  }
  else{
  setLoading(false);
  Utils.toastMessage("Failed To Load Event Details");
  }
notifyListeners();
}

bool eventLoading = false;
  seteventLoading(bool value){
    eventLoading = value;
    notifyListeners();
  }

  Future<void> fetchEventByDate(String date) async {

  // final eventRepo = EventRepository();
    final prefs = await SharedPreferences.getInstance();
// final date = changeDateYMD(DateTime.now().toString());
    setLoading(true);
notifyListeners();

  final response = await eventRepo.fetchEventList("date=$date");
  log("response in provider ==> ${response?.status} and response ${response?.statusText}");
  if(response?.status && response?.statusText == "List" ){
    _eventListModel = EventListDocs.fromJson(response?.body["data"]["list"]);
    setLoading(false);
    notifyListeners();
  }
  setLoading(false);
  notifyListeners();

}
  Future<void> fetchUpEventByDate(String date) async {

  // final eventRepo = EventRepository();
    final prefs = await SharedPreferences.getInstance();
// final date = changeDateYMD(DateTime.now().toString());
    setLoading(true);
notifyListeners();
    final todayDate = changeDateYMD(DateTime.now().toString());
    if(date == todayDate) {
      final response = await eventRepo.fetchEventList("filter=Upcoming");
      if (response?.status && response?.statusText == "List") {
        setLoading(false);
        _upEventListModel = EventListDocs.fromJson(response?.body["data"]["list"]);
        notifyListeners();
      }
    }else {
      final response = await eventRepo.fetchEventList("date=$date");

      log("response in provider ==> ${response?.status}");
      if (response?.status && response?.statusText == "List") {
        setLoading(false);
        _upEventListModel =  _upEventListModel = EventListDocs.fromJson(response?.body["data"]["list"]);
        notifyListeners();
      }
    }
  // final response = await eventRepo.fetchEventList("date=$date");
  // log("response in provider ==> ${response?.status} and response ${response?.statusText}");
  // if(response?.status && response?.statusText == "List" ){
  //   _upEventListModel = EventListDocs.fromJson(response?.body["data"]["list"]);
  //   setLoading(false);
  //   notifyListeners();
  // }
  setLoading(false);
  notifyListeners();

}
  Future<void> fetchUpcomingEvent() async {
  // final eventRepo = EventRepository();
    setLoading(true);
notifyListeners();

  final response = await eventRepo.fetchEventList("filter=Upcoming");
  log("response in provider ==> ${response?.status}");
  if(response?.status && response?.statusText == "List"){
    _upcomingEventList = EventListDocs.fromJson(response?.body["data"]["list"]);

    setLoading(false);
    notifyListeners();
  }
  setLoading(false);
  notifyListeners();

}
  Future<void> fetchCompletedEvent() async {
  // final eventRepo = EventRepository();
    setLoading(true);
notifyListeners();

  final response = await eventRepo.fetchEventList("filter=Completed");
  log("response in completed event provider ==> ${response?.status}");
  if(response?.status && response?.statusText == "List"){
    _completedEventList = EventListDocs.fromJson(response?.body["data"]["list"]);
    setLoading(false);
    notifyListeners();
  }
  setLoading(false);
  notifyListeners();

}
}