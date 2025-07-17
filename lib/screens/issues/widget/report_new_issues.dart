
import 'dart:developer';

import '../../../utils/app_imports.dart';
import '../provider/issue_provider.dart';

class ReportNewIssues extends StatefulWidget {
  const ReportNewIssues({super.key});

  @override
  State<ReportNewIssues> createState() => _ReportNewIssuesState();
}

class _ReportNewIssuesState extends State<ReportNewIssues> {
  final _issueKey = GlobalKey<FormState>();
@override
  void initState() {
    // TODO: implement initState
  WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
    final provider = Provider.of<IssueProvider>(context, listen: false);
    provider.clearController();
    provider.fetchCategoryList();
    provider.category == "";
    // provider.clearVenueData();

    // provider.clearVenueData();
  },);

    super.initState();
  }
  // @override
  // void dispose() {
  //   // TODO: implement dispose
  //   final provider = Provider.of<IssueProvider>(context, listen: false);
  //   provider.clearVenueData();
  //
  //   super.dispose();
  // }
  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
          final provider = Provider.of<IssueProvider>(context, listen: false);
          provider.clearVenueData();
          provider.fetchCategoryList();
      },
      child: Scaffold(

        appBar: CommonAppbar(title: "Report New Issues"),
        body: Consumer<IssueProvider>(
            builder: (context, issueProvider, child) {
              return Form(
                autovalidateMode: AutovalidateMode.disabled,
                key: _issueKey,
                child: ListView(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          hSizedBox1,
                          BahamasTextFormField(
                            autoValidateMode: AutovalidateMode.disabled,

                            controller:issueProvider.titleController ,
                            label: "Issue Title",
                            hintText: "Enter Issue Title",
                            validator: (value) {
                              if(value!.isEmpty){
                              return  "Please Enter Issue Title";

                              }
                              return null;
                            },
                            inputFormatters: [LengthLimitingTextInputFormatter(50)],
                          ),
                          BahamasTextFormField(
                            autoValidateMode: AutovalidateMode.disabled,

                            controller:issueProvider.descriptionController ,
                            // isValidator: true,

                            label: "Issue Description",
                            hintText: "Enter Issue Description",
                            maxLines:5,
                            validator: (value) {
                              if(value!.isEmpty){
                                return  "Please Enter Issue Description";

                              }
                              return null;
                            },
                            inputFormatters: [LengthLimitingTextInputFormatter(250)],
                          ),
                          // Padding(
                          //   padding: const EdgeInsets.only(
                          //       right: 12, top: 6, bottom: 8),
                          //   child: BahamasTextWidget(
                          //
                          //     text: "Issue Description",
                          //     fontSize: 14,
                          //     fontWeight: FontWeight.w600,
                          //     color: AppColors.blackBlue,
                          //   ),
                          // ),
                          // Container(
                          //   width: w,
                          //   height: 130,
                          //   padding: EdgeInsets.all(20),
                          //   decoration: BoxDecoration(
                          //     color: AppColors.white,
                          //     boxShadow: [
                          //       BoxShadow(
                          //         color: Colors.grey.withOpacity(0.4),
                          //         blurRadius: 4,
                          //         offset: Offset(0, 0),
                          //       ),
                          //     ],
                          //     borderRadius: BorderRadius.circular(12),
                          //   ),
                          //   child: Column(
                          //       mainAxisAlignment: MainAxisAlignment.start,
                          //       crossAxisAlignment: CrossAxisAlignment.start,
                          //       children: [
                          //         hSizedBox1,
                          //
                          //         // BahamasTextWidget(
                          //         //
                          //         //   text: "Enter Issue Description",
                          //         //   fontSize: 14,
                          //         //   fontWeight: FontWeight.w600,
                          //         //   color: Colors.grey.shade600,
                          //         // ),
                          //       ]
                          //   ),
                          // ),
                          BahamasTextFormField(
                            controller: issueProvider.venueController,
                            label: "Place or Venue",
                            hintText: "Enter place or venue",
                            // hintText: issueProvider.venue.isNotEmpty ? issueProvider.venue:"Enter place or venue",

                            isValidator: true,
                            readOnly: true,
                            validator: (value) {
                              if(value!.isEmpty){
                                return  "Please Enter Location";

                              }
                              return null;
                            },
                            suffixIcon: InkWell(
                              onTap: () async {
                                Navigator.pushNamed(context, AppRoutes.mapPickerScreen);
                                // final venue = await showLocationPicker(context);
                                // if (venue != null && venue.isNotEmpty) {
                                //   eventProvider.setVenue(venue);
                                //
                                // }
                              },
                              child: Padding(
                                padding: EdgeInsets.all(11.r),
                                child: Image.asset(AppAssets.iconLocation, width: 24.w, height: 24.w),
                              ),
                            ),
                            // label: "Location",
                            // hintText: "Enter Location",
                            inputFormatters: [LengthLimitingTextInputFormatter(25)],
                          ),
                          SizedBox(height: 20.h),

                          issueProvider.categoryNames.isEmpty  ? SizedBox.shrink() : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              BahamasTextWidget(
                                  text: "Select Category",
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.blackBlue,
                              ),
                              SizedBox(height: 10.h),
                              Container(
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.4),
                                      blurRadius: 4,
                                      offset: Offset(0, 0),
                                    ),
                                  ],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                                  child: DropdownButton(
                                    hint: issueProvider.category.isEmpty
                                        ? Text('Select category')
                                        : Text(issueProvider.category),
                                    isExpanded: true,

                                    underline: SizedBox(),

                                    // value: eventProvider.category.isEmpty ? "Select Category": eventProvider.category,
                                    // value: eventProvider.category,
                                    icon: Icon(Icons.keyboard_arrow_down_outlined,
                                        color: AppColors.blackBlue, size: 27.r),
                                    items: issueProvider.categoryNames.map((item) {
                                      return DropdownMenuItem(
                                          value: item,
                                          child: Text(
                                            item.toString(),
                                            style: GoogleFonts.montserrat(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w500,
                                                color: AppColors.blackBlue),
                                          ));
                                    }).toList(),
                                    onChanged: (value) {
                                      // final selected = eventProvider.categories
                                      //     .firstWhere((c) => c.name == value);
                                      issueProvider.changeCategory(
                                          (value ?? "").toString(),
                                          issueProvider.categoryIds[issueProvider
                                              .categoryNames
                                              .indexOf((value ?? "").toString())]);
                                      log("this is selected CategoryId ==> ${issueProvider.categoryId}");
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10.h),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              issueProvider.uploadImagePath != null ?Align(
                                alignment : Alignment.centerLeft,
                                child: SizedBox(

                                  height: 150.h,
                                  // width: 300.h,
                                  child: issueProvider.uploadImagePath != null
                                      ? Image.file(File(issueProvider.uploadImagePath!.path), fit: BoxFit.contain,)
                                      : Icon(
                                    Icons.file_upload_outlined,
                                    color: AppColors.white,
                                  ),
                                ),
                              ) : SizedBox.shrink(),

                              Padding(
                                padding: const EdgeInsets.only(
                                    right: 12, top: 6, bottom: 8),
                                child: BahamasTextWidget(
                                  text: "Upload Images",
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.blackBlue,
                                ),
                              ),
                              InkWell(
                                onTap : (){
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return AlertDialog(
                                        contentPadding: EdgeInsets.symmetric(horizontal: 15..w,vertical: 30.h),
                                        backgroundColor: AppColors.white,
                                        content: SizedBox(
                                          height: 130.h,
                                          child:Column(
                                            children: [
                                              InkWell(
                                                onTap: (){
                                                  issueProvider.pickImage(ImageSource.camera);

                                                  // controller.getImageCamera(context);
                                                  Navigator.pop(context);
                                                },
                                                child: Container(
                                                  height: 55.h,
                                                  width: double.infinity,
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(10.r),
                                                      color:   AppColors.primary ,
                                                      border: Border.all(color: AppColors.grey)),
                                                  child: Center(
                                                    child: BahamasTextWidget(text: "Camera", fontSize: 15.sp,
                                                        fontWeight: FontWeight.w700, color:   AppColors.white),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height: 20.h),
                                              InkWell(
                                                onTap: (){
                                                  issueProvider.pickImage(ImageSource.gallery,);

                                                  // controller.getImageGallery(context);
                                                  Navigator.pop(context);

                                                },
                                                child: Container(
                                                  height: 55.h,
                                                  width: double.infinity,
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(10.r),
                                                      color:   AppColors.primary , border: Border.all(color: AppColors.grey)),
                                                  child: Center(
                                                    child: BahamasTextWidget(text: "Gallery", fontSize: 15.sp, fontWeight: FontWeight.w700, color:  AppColors.white ),
                                                  ),
                                                ),
                                              )
                                            ],
                                          )
                                        ),
                                      );
                                    },
                                  );
                                  // issueProvider.pickImage(ImageSource.gallery);
                                },
                                child: issueProvider.isImageLoading ? Center(child: CircularProgressIndicator(),):Container(
                                  width: w,
                                  padding: EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.4),
                                        blurRadius: 4,
                                        offset: Offset(0, 0),
                                      ),
                                    ],
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Column(
                                    children: [
                                      Container(
                                        height: 50,
                                        width: 50,
                                        decoration: BoxDecoration(
                                          color: AppColors.secondary,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Center(
                                          child: Icon(
                                            Icons.file_upload_outlined,
                                            color: AppColors.white,
                                          ),
                                        ),
                                      ),
                                      hSizedBox1,
                                      BahamasTextWidget(
                                        text: "Upload Images",
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.blackBlue,
                                      ),
                                      hSizedBox1,
                                      BahamasTextWidget(
                                        text: "jpeg, png",
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.grey,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              hSizedBox2,
                              Row(
                                children: [
                                  Checkbox(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4.0),
                                    ),
                                    side: BorderSide(
                                      color: Color(0XFFE07819),
                                      width: 1.5,
                                    ),
                                    activeColor: Color(0XFFE07819),
                                    value: issueProvider.isAnonymous,
                                    onChanged: (bool? value) {
                                      issueProvider.setIsAnonymous();
                                    },
                                    materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  Expanded(
                                    child: InkWell(
                                      onTap: () {
                                      },
                                      child: RichText(
                                          text: TextSpan(children: [
                                            TextSpan(
                                                text: "Post as Anonymous ",
                                                style: GoogleFonts.cairo(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w400,
                                                    color: AppColors.black,
                                                    height: 1.5)),
                                          ])),
                                    ),
                                  ),
                                ],
                              ),
                              hSizedBox2,
                              BahamasButton(
                                height: 60,
                                radius: BorderRadius.circular(98),
                                width: MediaQuery.of(context).size.width,
                                onTap: () {
                                  if(_issueKey.currentState?.validate() ?? false){
                                    if(issueProvider.uploadImageUrl.isEmpty){
                                      Utils.toastMessage("Please Upload A Image");
                                    } else if(
                                    issueProvider.venueController.text.trim() ==""
                                    ){
                                      Utils.toastMessage("Please Select Place or Venue");
                                    }else if (issueProvider.category.isEmpty) {
                                      Utils.toastMessage(
                                          "Please Select Issue Cateogry Category");
                                    }
                                    else {
                                      issueProvider.createIssue();
                                    }
                                  }
                                  // Navigator.push(context,MaterialPageRoute(builder: (context)=> SubmissionConfirmationScreen()));
                                },
                                buttonText: "Report",
                              ),
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
              );
            }),
      ),
    );


  }

}
