import 'dart:developer';

import 'package:bahamas_constituent/utils/app_imports.dart';

import '../models/polls_and_surveys_model.dart';
import '../provider/polls_surveys_provider.dart';


class PollsAndSurveyListDetails extends StatelessWidget {
  final bool isPoll;
 final bool isOwn;
  final String text;
  final dynamic index;
  const PollsAndSurveyListDetails({
    super.key,
    required this.data,
    required this.isPoll,
    required this.index,
    required this.text,
    this.isOwn = false,
  });

  final PollOrSurvey? data;
statusValue(){
   if(data?.isActive == true){
    return "Deactivate";  }
  else if(data?.isActive == false){
    return "Activate";  }
}
  @override
  Widget build(BuildContext context) {
  final canClick = data?.timeLeft != "Poll Ended" ;
      // && data?.isVoted == false;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("$text ${isOwn ?   index : index}", style: GoogleFonts.poppins(color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w700)),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(5.r), color: AppColors.green),
              child: Center(
                child: Text(data!.isVoted ? "You have voted on this Poll":"You haven’t voted on this Poll", style: GoogleFonts.poppins(color: AppColors.white, fontSize: 10.sp, fontWeight: FontWeight.w600)),
              ),
            )
          ],
        ),
        SizedBox(height: 10.sp),
        Container(
          padding: EdgeInsets.all(10.r),
          margin: EdgeInsets.only(bottom: 20.h),
          decoration: BoxDecoration(
            color: AppColors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 4,
                offset: Offset(0, 0),
              ),
            ],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 29.w, vertical: 4.h),
                    decoration: BoxDecoration(
                        border: Border.all(color: data!.isActive ?  AppColors.green : AppColors.secondary, width: 1.w),
                        color: data!.isActive ?  AppColors.green.withOpacity(.1): AppColors.secondary.withOpacity(.1),
                        borderRadius: BorderRadius.circular(28.r)),
                    child: Center(
                      child: BahamasTextWidget(text: data!.isActive ? "Active":"InActive",
                          color: AppColors.black, fontSize: 12.sp, fontWeight: FontWeight.w700),
                    ),
                  ),
                  Spacer(),
                  BahamasTextWidget(text: "Total ${data?.totalResponse} Votes", color: AppColors.blackBlue, fontSize: 12.sp, fontWeight: FontWeight.w700),
                  SizedBox(width: 10.w),
                  isOwn ? Consumer<PollsAndSurveysProvider>(
                    builder: (context ,pollsAndSurveysProvider, child) {
                    return  PopupMenuButton(
                          color: AppColors.white,
                          offset: Offset(0, 40),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          onSelected: (value) {
                            if (value == 0) {
                              // isPoll ? {
                                pollsAndSurveysProvider.pollNameController.text = data?.title ?? "";
                                pollsAndSurveysProvider.descriptionController.text = data?.description ?? "";
                                pollsAndSurveysProvider.pollSurveyId = data?.id ?? "";
                                pollsAndSurveysProvider.setLaunchDate(data?.startDate ?? '');
                                pollsAndSurveysProvider.setClosingDate(data?.endDate ?? '');

                              // } : null;
                              Navigator.pushNamed(context,
                                   AppRoutes.editSurveysScreen ,
                              arguments: {
                                "dataModel" : data
                              }
                              );
                            } else if (value == 1) {
                              showDialog(
                                 barrierDismissible: false,
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    contentPadding: EdgeInsets.only(top: 10.h, left: 20.w, right: 20.w),
                                    backgroundColor: AppColors.white,
                                    content: SizedBox(
                                      height: 250.h,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              SizedBox(height: 30.h, width: 30.w),
                                              Image.asset(AppAssets.iconDeactiveate, height: 100.w, width: 100.w),
                                              InkWell(
                                                  onTap: () {
                                                    Navigator.of(context).pop();
                                                  },
                                                  child: Image.asset(AppAssets.iconClear, height: 35.w, width: 35.w, fit: BoxFit.fill)),
                                            ],
                                          ),
                                          SizedBox(height: 10.h),
                                          BahamasTextWidget(
                                            text: "Are you sure?",
                                            fontSize: 18.sp,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.blackBlue,
                                          ),
                                          BahamasTextWidget(
                                            text: "Do you want to ${statusValue().toString()} this poll",
                                            // text: "Do you want to ${statusValue().toString()} this poll",
                                            fontSize: 15.sp,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.grey,
                                          ),
                                          SizedBox(height: 15.h),
                                          Consumer<PollsAndSurveysProvider>(builder: (context, value, child) {
                                            return   value.buttonLoading ? Center(child: CircularProgressIndicator(),):
                                            Padding(
                                              padding: EdgeInsets.symmetric(horizontal: 45.w),
                                              child: BahamasButton(
                                                height: 40.h,
                                                textStyle: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w700, color: AppColors.white),
                                                radius: BorderRadius.circular(50.r),
                                                onTap: () {
                                                  pollsAndSurveysProvider.changeStatusPollSurvey(data!.id).then((value) {

                                                    Navigator.pop(NavigatorService.navigatorKey.currentContext!);
                                                  },);
                                                },
                                                buttonText: 'Yes, Confirm',
                                              ),
                                            );
                                          },)

                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );
                            }
                            else if (value == 2) {
                              showDialog(
                                barrierDismissible: false,
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    contentPadding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
                                    backgroundColor: AppColors.white,

                                    content: SizedBox(
                                      height: 250.h,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              SizedBox(height: 30.h, width: 30.w),
                                              Image.asset(AppAssets.iconDeleteCircle, height: 100.w, width: 100.w),
                                              InkWell(
                                                  onTap: () {
                                                    log("closed button Clicked");
                                                    Navigator.pop(context);
                                                    pollsAndSurveysProvider.deletePollSurvey(data!.id);
                                                  },
                                                  child: Image.asset(AppAssets.iconClear, height: 35.w, width: 35.w, fit: BoxFit.fill)),
                                            ],
                                          ),
                                          SizedBox(height: 10.h),
                                          BahamasTextWidget(
                                            text: "Are you sure?",
                                            fontSize: 20.sp,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.blackBlue,
                                          ),
                                          BahamasTextWidget(
                                            text: "Are you sure you want to Delete this ?",
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.grey,
                                          ),
                                          SizedBox(height: 15.h),
                                          pollsAndSurveysProvider.buttonLoading ? Center(child: CircularProgressIndicator(),):Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 45.w),
                                            child: BahamasButton(
                                              height: 40.h,
                                              textStyle: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w700, color: AppColors.white),
                                              radius: BorderRadius.circular(50.r),
                                              onTap: () {
                                                pollsAndSurveysProvider.deletePollSurvey(data!.id).then((value) {
                                                  Navigator.pop(NavigatorService.navigatorKey.currentContext!);
                                                },);
                                                log("delete poll survey clicked");
                                              },
                                              buttonText: 'Yes, Confirm',
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );
                            }
                          },
                          itemBuilder: (context) => [
                            PopupMenuItem(
                              height: 44.h,
                              value: 0,
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Image.asset(AppAssets.iconEditBg, height: 30.w, width: 30.w),
                                      SizedBox(width: 8.w),
                                      BahamasTextWidget(
                                        text: "Edit   ",
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.black0303,
                                      )
                                    ],
                                  ),
                                  SizedBox(height: 10.h),
                                  Container(
                                    height: 1.h,
                                    width: double.infinity,
                                    color: AppColors.lightDivider,
                                  )
                                ],
                              ),
                            ),
                            PopupMenuItem(
                              height: 44.h,
                              value: 1,
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Image.asset(AppAssets.iconUnreadAll, height: 30.w, width: 30.w),
                                      SizedBox(width: 8.w),
                                      BahamasTextWidget(
                                        text:statusValue().toString(),
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.black0303,
                                      )
                                    ],
                                  ),
                                  SizedBox(height: 10.h),
                                  Container(
                                    height: 1.h,
                                    width: double.infinity,
                                    color: AppColors.lightDivider,
                                  )
                                ],
                              ),
                            ),
                            PopupMenuItem(

                              height: 36.h,
                              value: 2,
                              child: Row(
                                children: [
                                  Image.asset(AppAssets.iconDelectRed, height: 30.w, width: 30.w),
                                  SizedBox(width: 8.w),
                                  BahamasTextWidget(
                                    text: "Delete",
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.black0303,
                                  )
                                ],
                              ),
                            ),
                          ],
                          child: Image.asset(AppAssets.menu, width: 20.w, height: 20.h));
                    },

                  ) : SizedBox.shrink()
                ],
              ),
              SizedBox(height: 8.h),
              BahamasTextWidget(
                  text: data!.description, textAlign: TextAlign.start, color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w500),
              SizedBox(height: 8.h),
              InkWell(
                onTap: canClick == false ? (){Utils.toastMessage("${data?.type} Ended");}:data?.type== "Polls" ? () {
                  data!.isVoted ?Navigator.pushNamed(context, AppRoutes.pollsDownloadScreen, arguments: {"pollSurveyId": data?.id}) :
                  Navigator.pushNamed(context, AppRoutes.pollsQuestionScreen, arguments: {
                    "pollSurveyId" : data?.id
                  });

                } :() {
                data!.isVoted ?Navigator.pushNamed(context, AppRoutes.pollsDownloadScreen, arguments: {"pollSurveyId": data?.id}) :

                Navigator.pushNamed(context, AppRoutes.surveyQuestionScreen, arguments: {
                    "pollSurveyId" : data?.id
                  });
                } ,
                child:
                Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    // Background bar
                    Container(
                      height: 40.h,
                      width: MediaQuery.of(context).size.width - 32.w,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),

                    // Foreground progress bar
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final fullWidth = constraints.maxWidth;
                        final progress = (data?.progressUntilEnd ?? 0.0).clamp(0.0, 0.5);
                        final filledWidth = fullWidth * (progress * 2); // Your logic doubles the progress

                        return AnimatedContainer(
                          duration: Duration(milliseconds: 500),
                          width: filledWidth,
                          height: 40.h,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: (filledWidth > 60)
                              ? Center(
                            child: Text(
                              data?.timeLeft.toString() ?? "No data Found",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                color: AppColors.white,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          )
                              : const SizedBox.shrink(), // Hide text if space too small
                        );
                      },
                    ),

                    // Text always visible (optional overlay)
                    if ((data?.progressUntilEnd ?? 0.0) < 0.1)
                      Positioned.fill(
                        child: Center(
                          child: Text(
                            data?.timeLeft.toString() ?? "No data Found",
                            style: GoogleFonts.poppins(
                              color: AppColors.blackBlue,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                  ],
                )

                // Stack(
                //   children: [
                //     Container(
                //       height: 40.h,
                //       width: MediaQuery.of(context).size.width - 32.w,
                //       decoration: BoxDecoration(
                //         color: AppColors.primary.withOpacity(.1),
                //         borderRadius: BorderRadius.circular(10.r),
                //       ),
                //     ),
                //     Container(
                //       height: 40.h,
                //       width: (MediaQuery.of(context).size.width - 32.w) * data?.progressUntilEnd * 2,
                //       decoration: BoxDecoration(
                //         color: AppColors.primary,
                //         borderRadius: BorderRadius.circular(10.r),
                //       ),
                //       child: Center(
                //         child: Text(data?.timeLeft.toString() ?? "No data Found",
                //             textAlign: TextAlign.center,
                //             style: GoogleFonts.poppins(color: AppColors.white, fontSize: 12.sp,
                //
                //                 fontWeight: FontWeight.w700)),
                //       ),
                //     ),
                //   ],
                // ),
              ),
            ],
          ),
        ),

      ],
    );
  }

}
