
import '../../../utils/app_imports.dart';
import '../provider/bill_proposal_provider.dart';

class ProposeBillScreen extends StatefulWidget {
  const ProposeBillScreen({super.key});

  @override
  State<ProposeBillScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<ProposeBillScreen> {
  final _issueKey = GlobalKey<FormState>();
@override
  void initState() {
    // TODO: implement initState
  WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
    final provider = Provider.of<BillProposalProvider>(context, listen: false);
    provider.clearController();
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
          final provider = Provider.of<BillProposalProvider>(context, listen: false);
          provider.clearVenueData();
      },
      child: Scaffold(

        appBar: CommonAppbar(title: "Propose New Bill"),
        body: Consumer<BillProposalProvider>(
            builder: (context, issueProvider, child) {
              return Form(
                key: _issueKey,
                child: ListView(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          hSizedBox1,
                          BahamasTextFormField(
                            controller:issueProvider.titleController ,
                            label: "Bill Title",
                            hintText: "Enter Bill Title",
                            validator: (value) {
                              if(value!.isEmpty){
                              return  "Please Enter Bill Title";

                              }
                              return null;
                            },
                            inputFormatters: [LengthLimitingTextInputFormatter(50)],
                          ),
                          BahamasTextFormField(
                            controller:issueProvider.descriptionController ,
                            // isValidator: true,

                            label: "Bill Description",
                            hintText: "Enter Bill Description",
                            maxLines:5,
                            validator: (value) {
                              if(value!.isEmpty){
                                return  "Please Enter Bill Description";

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
                                child: Container(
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
                                    }
                                    else {
                                      issueProvider.createBill();
                                    }
                                  }
                                  // Navigator.push(context,MaterialPageRoute(builder: (context)=> SubmissionConfirmationScreen()));
                                },
                                buttonText: "Propose",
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
