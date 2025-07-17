import 'dart:developer';

import 'package:bahamas_constituent/data/services/repository/policy_repo.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';
import 'package:http/http.dart' as http;
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';

import '../models/policylist_model.dart';

class PolicyProvider extends ChangeNotifier {
  TextEditingController policyContentController = TextEditingController();
  final PolicyRepo policyRepo = PolicyRepo();


  PolicyListData? _policyList;
  PolicyListData? get policyList => _policyList;
  final List<PolicyItem?> _filteredList = [];
  List<PolicyItem?> get filteredList => _filteredList;
  PolicyItem? _policyDetails ;
  PolicyItem? get policyDetails => _policyDetails;

bool isLoading = false;
setLoading(bool value){
  isLoading = value;
  notifyListeners();
}
bool buttonLoading = false;
  setButtonLoading(bool value){
    buttonLoading = value;
  notifyListeners();
}
  policyProviderSS() {
    policyContentController.addListener(() {
      notifyListeners(); // 🔥 This makes the UI update as the text changes
    });
  }

  List categoryList = ["Category 1", "Category 2", "Category 3", "Category 4", "Category 5"];
  String? category;
  void changeCategory(String categoryS) {
    category = categoryS;
    notifyListeners();
  }

  // show calender
  DateTime? selectedDate;
  Future<void> pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      selectedDate = picked;
      notifyListeners();
    }
  }

  Future<void> fetchPolicyList()async{
    setLoading(true);
    final response = await PolicyRepo().fetchPolicyList();
    log("fetch policy response code ==> ${response?.statusText} and message ${response?.message}");
    if(response?.statusText == "Policy list fetched Successfully" || response?.message == "List"){
      // _mpTeamList = MpTeamData.fromJson(result.body['data']);
      _policyList = PolicyListData.fromJson(response?.body['data']);
      log("Successfully Fetched Policy List ${policyList?.docs.length}");
      setLoading(false);
      // _filteredList =_policyList;
      notifyListeners();
    }else {
      setLoading(false);
      Utils.toastMessage("Failed to Load Policy List");
      log("failed to Fetched Policy List");

    }
    notifyListeners();

  }
  Set<int> loadingIndices = {}; // or use Set<String> if based on IDs
  bool isLoadingAt(int index) {
    return loadingIndices.contains(index);
  }
  void setLoadingForIndex(int index, bool isLoading) {
    if (isLoading) {
      loadingIndices.add(index);
    } else {
      loadingIndices.remove(index);
    }
    notifyListeners();
  }
  Future<void> downloadAndSaveImage(String url) async {
    setButtonLoading(true);
    final response = await http.get(Uri.parse(url));
    final documentDirectory = await getApplicationDocumentsDirectory();
    final localPath = '${documentDirectory.path}/youth-plan.png';

    final file = File(localPath);
    await file.writeAsBytes(response.bodyBytes);
    if(response.statusCode == 200){
      setButtonLoading(false);
      if(localPath.isNotEmpty ){
        Utils.actionSnackBar("file Downloaded", SnackBarAction(
          label: "Open",

          onPressed: () {
            OpenFile.open(localPath); // Opens file using open_file package
          },
        )  ,NavigatorService.navigatorKey.currentContext!);
      }else {
        setButtonLoading(false);

        Utils.snackBar("File Not Downloaded", NavigatorService.navigatorKey.currentContext!);
      }
      notifyListeners();
    }else {
      setButtonLoading(false);

      Utils.toastMessage("Error Download File");
    }

    notifyListeners();
  }

  Future<void> fetchPolicyDetail(String policyId)async{
    setLoading(true);
    final response = await policyRepo.fetchPolicyDetail(policyId);
    log("fetch policy response code ==> ${response?.statusText} and message ${response?.message}");

    if(response?.message == "Policy Detail get successfully" && response?.statusText == "SUCCESS"){
      setLoading(false);
      _policyDetails = PolicyItem.fromJson(response?.body['data']);
      notifyListeners();
      // selectedDate = DateTime.parse(response.data.effectiveDate);
      log("Successfully Fetched Policy Details");
    }else {
      setLoading(false);

      Utils.toastMessage("Failed to Load Policy Details");
      log("failed to Fetched Policy Details");

    }
  }



  int count = 1;
  void add() {
    count++;
    notifyListeners();
  }

  void remove(int index) {
    if (index >= 0) {
      count--;
    }
    notifyListeners();
  }
}
