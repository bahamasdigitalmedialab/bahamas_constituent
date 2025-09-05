import 'dart:developer';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:http/http.dart' as http;
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../utils/app_imports.dart';
import '../provider/bill_proposal_provider.dart';

class BillDetailScreen extends StatefulWidget {
  String issueId;

  BillDetailScreen({super.key, required this.issueId});

  @override
  State<BillDetailScreen> createState() => _BillDetailScreenState();
}

class _BillDetailScreenState extends State<BillDetailScreen> with WidgetsBindingObserver  {
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<BillProposalProvider>(context, listen : false);
      provider.fetchIssueDetail(widget.issueId);
      // WidgetsBinding.instance.addObserver(this);
      // provider.fetchIssueList();
    });
    super.initState();
  }



  // @override
  // void dispose() {
  //   WidgetsBinding.instance.removeObserver(this);
  //   super.dispose();
  // }
// @override
//   void didChangeDependencies() {
//     // TODO: implement didChangeDependencies
//   final provider = Provider.of<IssueProvider>(context, listen : false);
//   provider.fetchIssueDetail(widget.issueId);
//     super.didChangeDependencies();
//   }
  // @override
  // void didChangeAppLifecycleState(AppLifecycleState state) {
  //   log("this is state $state");
  //   if (!mounted) return;
  //   log("this is state $state");
  //   if (state == AppLifecycleState.resumed) {
  //     // App came back from background or external intent
  //     // Rebuild, fetch data, or restore UI if needed
  //     setState(() {});
  //   }
  // }
  void _showFullImage(BuildContext context, String imageUrl) {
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

  Future<void> _downloadImage(BuildContext context, String imageUrl) async {
    final status = await Utils.requestStoragePermission();
    if (status.isGranted) {
      try {
        final response = await http.get(Uri.parse(imageUrl));
        if (response.statusCode != 200) {
          throw Exception("Failed to load image");
        }
        final dirc = await getOrCreateDownloadSubdirectory();
        final filePath = '${dirc!.path}/${imageUrl.split('/').last}';
        log(filePath);
        final file = File(filePath);
        await file.writeAsBytes(response.bodyBytes);

        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(content: Text("Download started",)),
        // );
        Utils.actionSnackBar("file Downloaded", SnackBarAction(
          label: "Open",

          onPressed: () {
            OpenFile.open(filePath); // Opens file using open_file package
          },
        )  ,
            NavigatorService.navigatorKey.currentContext!
            // context

        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to start download")),
        );
      }
    } else if (status.isDenied) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Storage permission denied")),
      );
    } else if (status.isPermanentlyDenied) {
      openAppSettings();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please grant storage permission from settings")),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BillProposalProvider>(context, listen : false);
    return Scaffold(
      appBar: CommonAppbar(title: "Bill Proposed"),
      body: SingleChildScrollView(
        child: Consumer<BillProposalProvider>(
          builder: (context, value, child) {
            final issueDetail = provider.issueDetail;
            // String getFileNameFromUrl(String url) {
            //   return Uri.parse(url).path.split('/').last;
            // }
            //
            // final filename = getFileNameFromUrl(issueDetail.attachments.toString());
         return value.isLoading ? Center(child: CircularProgressIndicator(),) : Column(
           children: [
             ListView(
               shrinkWrap: true,
               children: [
                 if(issueDetail == null)
                   Center(child: BahamasTextWidget(text: "No Detail Found"),),
                 if(issueDetail != null)
                   Padding(
                     padding: const EdgeInsets.all(15.0),
                     child:Column(
                       children: [
                         hSizedBox1,
                         Container(
                           // width: 326,
                           padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                           decoration: BoxDecoration(
                             borderRadius: BorderRadius.circular(10),
                             color: Colors.white,
                             boxShadow: [
                               BoxShadow(blurRadius: 4, color: AppColors.shadow)
                             ],
                           ),
                           child: Column(
                             children: [
                               Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                 children: [
                                   BahamasTextWidget(
                                     text: "Proposal ID",
                                     fontWeight: FontWeight.w700,
                                     fontSize: 14,
                                   ),
                                   BahamasTextWidget(
                                     text: issueDetail.titleId ?? "N/a",
                                     fontWeight: FontWeight.w500,
                                     color: AppColors.grey,
                                     fontSize: 13,
                                   ),
                                 ],
                               ),
                               hSizedBox,
                               Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                 children: [
                                   BahamasTextWidget(
                                     text: "Reported On",
                                     fontWeight: FontWeight.w700,
                                     fontSize: 14,
                                   ),
                                   BahamasTextWidget(
                                     text: changeDateFormatDHA(issueDetail.dateReported),
                                     fontWeight: FontWeight.w500,
                                     color: AppColors.grey,
                                     fontSize: 13,
                                   ),
                                 ],
                               ),
                               hSizedBox,
                               Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                 children: [
                                   BahamasTextWidget(
                                     text: "Current Stage",
                                     fontWeight: FontWeight.w700,
                                     fontSize: 14,
                                   ),
                                   Container(
                                     padding: EdgeInsets.symmetric(
                                         vertical: 2, horizontal: 10),
                                     decoration: BoxDecoration(
                                       color: issueDetail.status == "Resolved" ?  AppColors.green:
                                       issueDetail.status == "Received" ?AppColors.secondary :
                                       Color(0xFFFF9533),
                                       borderRadius: BorderRadius.circular(28),
                                     ),
                                     child: BahamasTextWidget(
                                       text: issueDetail.status == "Open" ? "Recieved" : issueDetail.status ?? "",
                                       fontSize: 13,
                                       fontWeight: FontWeight.w600,
                                       color: issueDetail.status == "Resolved" ? AppColors.white:AppColors.black,
                                     ),
                                   )
                                 ],
                               ),
                             ],
                           ),
                         ),
                         hSizedBox2,
                         Container(
                           padding: const EdgeInsets.symmetric(horizontal: 10),
                           child:
                           Stack(
                             children: [
                               Positioned(
                                 top: 5,
                                 left: 7,
                                 child: Column(
                                   children: List.generate(16, (value) {
                                     return BahamasTextWidget(
                                       text: "|",
                                       fontSize: 5,
                                       fontWeight: FontWeight.w900,
                                     );
                                   }),
                                 ),
                               ),
                               Column(
                                 children: [
                                   DotsProgress(
                                       title: "Received",
                                       time:  issueDetail.logs?.open !=null ?changeDateFormatUDHA(issueDetail.logs?.open??DateTime.now().toString()) : changeDateFormatUDHA(issueDetail.dateReported),
                                       status: "Received",
                                       dotColor: issueDetail.logs?.open !=null ? AppColors.primary :AppColors.greenLight),
                                   DotsProgress(
                                       title: "In Progress",
                                       time: issueDetail.logs?.inProgress !=null ?value.getTimeAgoShort(issueDetail.dateReported, issueDetail.logs?.inProgress) : "",
                                       status: issueDetail.logs?.resolved !=null ?"Processed" :issueDetail.logs?.inProgress !=null ? "Ongoing" : "Pending" ,
                                       dotColor: issueDetail.logs?.inProgress !=null ? AppColors.primary :AppColors.greenLight,
        
                                       statusColor: AppColors.greenLight),
                                   DotsProgress(
                                       title: "Resolved",
                                       time: issueDetail.logs?.resolved !=null ?value.getTimeAgoShort(issueDetail.logs?.inProgress, issueDetail.logs?.resolved) : "",
                                       status: issueDetail.logs?.resolved !=null ?"Resolved" : "Pending",
                                       dotColor: issueDetail.logs?.resolved !=null ? AppColors.primary :AppColors.greenLight,
        
                                       statusColor:AppColors.greenLight,
                                       height: 30),
                                 ],
                               ),
        
                             ],
                           ),
                         ),
                         hSizedBox2,
                         Container(
                           width: w,
                           padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                           decoration: BoxDecoration(
                             borderRadius: BorderRadius.circular(10),
                             color: Colors.white,
                             boxShadow: [
                               BoxShadow(blurRadius: 4, color: AppColors.shadow)
                             ],
                           ),
                           child: Column(
                             crossAxisAlignment: CrossAxisAlignment.start,
                             children: [
                               Row(
                                 children: [
                                   ClipRRect(
                                     borderRadius: BorderRadius.circular(100),
                                     child: CachedNetworkImage(
                                      imageUrl:  issueDetail.reportedBy?.image ?? "",
                                       height: 30,
                                       width: 30,
                                       fit: BoxFit.cover,
                                         placeholder: (context, url) => Container(
                                           height: 30,
                                           width: 30,
                                           color: Color(0xffEAF7FB),
                                           child: Icon(
                                             Icons.person,
                                             size: 30,
                                             color: AppColors.primary,
                                           ),
                                         ),
                                         errorWidget: (context, url, error) =>
                                             Container(
                                               height: 30,
                                               width: 30,
                                               color: Color(0xffEAF7FB),
                                               child: Icon(
                                                 Icons.person,
                                                 size: 30,
                                                 color: AppColors.primary,
                                               ),
                                             ),
                                       // errorBuilder: (context, error, stackTrace) => Icon(Icons.error_outline_outlined),
        
                                     ),
                                   ),
                                   wSizedBox1,
                                   BahamasTextWidget(
                                     text: issueDetail.reportedBy?.name ?? "N/a",
                                     fontSize: 14,
                                     fontWeight: FontWeight.w700,
                                   )
                                 ],
                               ),
                               hSizedBox1,
                               BahamasTextWidget(
                                 text: "Uploaded Images",
                                 fontSize: 14,
                                 fontWeight: FontWeight.w700,
                               ),
                               hSizedBox,
                               issueDetail.attachments != null ?Column(children: issueDetail.attachments!.map((image) {
                                 return  ImageWidget(image);
                               }).toList(),) : Center(child: CircularProgressIndicator(),),
                               // ImageWidget(),
                               hSizedBox,
                               BahamasTextWidget(
                                 text: "Location",
                                 fontSize: 14,
                                 fontWeight: FontWeight.w700,
                               ),
                               hSizedBox1,
                               BahamasTextWidget(
                                 textAlign: TextAlign.left,
                                 text: issueDetail.location ?? "Not Found",
                                 fontSize: 13,
                                 color: AppColors.grey,
                                 fontWeight: FontWeight.w500,
                               ),
                               hSizedBox1,
                               BahamasTextWidget(
                                 text: "Title",
                                 fontSize: 14,
                                 fontWeight: FontWeight.w700,
                               ),
                               hSizedBox1,
                               BahamasTextWidget(
                                 textAlign: TextAlign.left,
                                 text:
                                 issueDetail.title ?? "No Title Found",
                                 fontSize: 13,
                                 color: AppColors.grey,
                                 fontWeight: FontWeight.w500,
                               ),   hSizedBox1,
                               BahamasTextWidget(
                                 text: "Description",
                                 fontSize: 14,
                                 fontWeight: FontWeight.w700,
                               ),
                               hSizedBox1,
                               BahamasTextWidget(
                                 textAlign: TextAlign.left,
                                 text:
                                 issueDetail.description ?? "No Description Found",
                                 fontSize: 13,
                                 color: AppColors.grey,
                                 fontWeight: FontWeight.w500,
                               ),
                             ],
                           ),
                         ),
                       ],
                     ),
                   ),
        
        
        
        
               ],
             ),
             SizedBox(height: MediaQuery.of(context).padding.bottom,)
           ],
         );
          },
        
        ),
      ),
    );
  }

  Widget DotsProgress({
    required String title,
    required String time,
    required String status,
    final double? height,
    Color? statusColor,
    Color? dotColor,
  }) {
    return SizedBox(
      height: height ?? 50,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                Icons.circle,
                size: 15,
                color: dotColor ?? AppColors.greyLight,
              ),
              wSizedBox1,
              BahamasTextWidget(
                text: title,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ],
          ),
          Row(
            children: [
              BahamasTextWidget(
                text: time,
                fontWeight: FontWeight.w500,
                color: AppColors.grey,
                letterSpacing: -0.2,
                fontSize: 10,
              ),
              wSizedBox1,
              Container(
                padding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
                decoration: BoxDecoration(
                  color: statusColor ?? AppColors.greyLight,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: BahamasTextWidget(
                  text: status,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: AppColors.black,
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget ImageWidget(String e) {
    log("this is image url $e");
    String getFileNameFromUrl(String url) {
      return Uri.parse(url).path.split('.').last;
    }

    final filename = getFileNameFromUrl(e);
    return   Container(
      margin: EdgeInsets.symmetric(vertical: 5),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: AppColors.greyEC, width: 2),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Leading Icon


          // Title and Subtitle
          Row(
            children: [
              SizedBox(width: 10),

              Container(
                height: 40,
                width: 40,
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  shape: BoxShape.circle,
                ),
                child: Image.asset(AppAssets.fileIcon),
              ),

              Column(

                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BahamasTextWidget(
                    text: "image.${filename}",
                    fontSize: 13,
                    fontWeight: FontWeight.w500,

                  ),
                  BahamasTextWidget(
                    text: "1mb",
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
            ],
          ),

          // Trailing Icons
          Consumer<BillProposalProvider>(builder: (context, value, child) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints(),
                  onPressed: () {
                    _showFullImage(context,value.issueDetail?.attachments!.first ?? "" );
                  },
                  icon: Icon(Icons.visibility, color: AppColors.blackBlue),
                ),
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints(),
                  onPressed: () async {
                    // final  status =  await Utils.requestStoragePermission();
                    // log(status.name);
                    await _downloadImage(context,value.issueDetail!.attachments!.first );
                  },
                  icon: Icon(Icons.file_download_outlined,
                      color: AppColors.blackBlue),
                ),
              ],
            );
          },

          ),
        ],
      ),
    );

  }
}
