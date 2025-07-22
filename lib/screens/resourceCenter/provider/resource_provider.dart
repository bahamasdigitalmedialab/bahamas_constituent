import 'dart:developer';
import 'dart:io';

import 'package:bahamas_constituent/data/services/repository/resource_repo.dart';
import 'package:bahamas_constituent/small-widgets/app_date_time_formatter.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../utils/routes/navigator_service.dart';
import '../../../utils/utils.dart';
import '../model/reource_category_model.dart';
import '../model/resource_detail_model.dart';
class ResourceProvider extends ChangeNotifier {


  final TextEditingController queryController = TextEditingController();
  final ResourceRepo resourceRepo = ResourceRepo();
  ResourceCategoryList? _resourceCategoryList;
  ResourceCategoryList? get resourceCategoryList => _resourceCategoryList;

  ResourcesList? _resourceDetail;
  ResourcesList? get resourceDetail => _resourceDetail;

  ResourcesList? _filteredResourceDetail;
  ResourcesList? get filteredResourceDetail => _filteredResourceDetail;

  String selectedDate = "Select Date";
  DateTime? filterDate;
  setSelectedDate(String value, DateTime date){
    selectedDate = value;
    filterDate = date;
  notifyListeners();
  }
clearQuery(){
    selectedDate = "Select Date";
    notifyListeners();
}
  bool isLoading = false;
  setLoading(bool value){
    isLoading = value;
    notifyListeners();
  }

  searchResources(String query){
    if (_resourceDetail == null) return;

    if (query.isEmpty) {
      _filteredResourceDetail = _resourceDetail;
    }else {
      final allResources =  _resourceDetail?.resourceList;
      final filterList = allResources?.where((element) {
        final date =  changeDateYMD(element.createdAt.toString());

        final nameMatch =  element.title.toLowerCase().contains(query.toLowerCase());
        final dateMatch = element.createdAt?.contains(query);
        return nameMatch || dateMatch!;
      },).toList();
      _filteredResourceDetail = ResourcesList(
        resourceList: filterList
      ) ;
    }
notifyListeners();

  }
  bool isButtonLoading = false;
  setButtonLoading(bool value){
    isButtonLoading= value;
    notifyListeners();
  }
  Set<int> loadingIndices = {}; // or use Set<String> if based on IDs

  void setLoadingForIndex(int index, bool isLoading) {
    if (isLoading) {
      loadingIndices.add(index);
    } else {
      loadingIndices.remove(index);
    }
    notifyListeners();
  }
  bool isLoadingAt(int index) {
    return loadingIndices.contains(index);
  }
  Future<Directory?> getOrCreateDownloadSubdirectory() async {
    Directory? baseDir;
    try {
      if (Platform.isAndroid) {
        if (!await Permission.manageExternalStorage.request().isGranted) {
          return null;
        }
        baseDir = Directory('/storage/emulated/0/Download');
      } else if (Platform.isIOS) {
        baseDir = await getApplicationDocumentsDirectory();
      }
      if (baseDir == null) return null;
      final Directory targetDir = Directory(baseDir.path);
      if (!await targetDir.exists()) {
        await targetDir.create(recursive: true);
      } else {

      }

      return targetDir;
    } catch (e) {
      return null;
    }
  }
  Future<void> downloadImage(BuildContext context, String imageUrl) async {

    setButtonLoading(true);
    final status = await Utils.requestStoragePermission();
    if (status.isGranted) {
      try {
        final response = await http.get(Uri.parse(imageUrl));
        if (response.statusCode != 200) {
          setButtonLoading(false);

          throw Exception("Failed to load image");
        }
        final dirc = await getOrCreateDownloadSubdirectory();
        final filePath = '${dirc!.path}/${imageUrl.split('/').last}';
        log(filePath);
        final file = File(filePath);
        await file.writeAsBytes(response.bodyBytes);
        setButtonLoading(false);

        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(content: Text("Download started",)),
        // );
        Utils.actionSnackBar("file Downloaded", SnackBarAction(
          label: "Open",

          onPressed: () {
            OpenFile.open(filePath); // Opens file using open_file package
          },
        )  ,NavigatorService.navigatorKey.currentContext!);
      } catch (e) {
        setButtonLoading(false);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to start download")),
        );
      }
    } else if (status.isDenied) {
      setButtonLoading(false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Storage permission denied")),
      );
    } else if (status.isPermanentlyDenied) {
      setButtonLoading(false);

      openAppSettings();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please grant storage permission from settings")),
      );
    }
  }
  void showFullImage(BuildContext context, String imageUrl) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Container(
          padding: EdgeInsets.all(8),
          child: InteractiveViewer(
            minScale: 0.1,
            maxScale: 4.0,
            child: Image.network(
              imageUrl,
              fit: BoxFit.contain,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(
                  child: CircularProgressIndicator(),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Center(child: Text("Failed to load image"));
              },
            ),
          ),
        ),
      ),
    );
  }



  Future<void> fetchCategoryList() async {
setLoading(true);
    final result = await resourceRepo.fetchResourceCategory();
    log("this is result status ${result?.status} and statustext : ${result?.statusText}");
    if (result?.status && result?.statusText == "SUCCESS") {
      setLoading(false);
      _resourceCategoryList = ResourceCategoryList.fromJson(result?.body['data']);
      notifyListeners();
    } else {
      setLoading(false);
      Utils.toastMessage("Failed to load Category List");
    }
    notifyListeners();
  }
  Future<void> fetchCategoryDetail(String category) async {
        setLoading(true);
        Map<String, dynamic> data = {
          "category" : category
          };
    final result = await resourceRepo.fetchResourceDetail(data);
    log("this is result status ${result?.status} and statustext : ${result?.statusText}");
    if (result?.status && result?.statusText == "SUCCESS") {
      setLoading(false);
      _resourceDetail = ResourcesList.fromJson(result?.body['data']);
      _filteredResourceDetail = ResourcesList.fromJson(result?.body['data']);

      notifyListeners();
    } else {
      setLoading(false);
      Utils.toastMessage("Failed to load Category List");
    }
    notifyListeners();
  }
}