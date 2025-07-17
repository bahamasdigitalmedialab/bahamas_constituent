import 'dart:developer';
import 'package:bahamas_constituent/screens/event_calender/provider/event_provider.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';
import '../../event_calender/provider/feedback_provider.dart';

class ReviewScreen extends StatefulWidget {
  final String eventId;

  const ReviewScreen({super.key, required this.eventId});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  final TextEditingController textQuestion = TextEditingController();
  // To store user responses
  // final provider  = Provider.of<FeedbackProvider>(navKey.currentContext!, listen: false);
  final provider  = NavigatorService.navigatorKey.currentContext!.watch<FeedbackProvider>();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {

      final feedbackProvider =
      Provider.of<FeedbackProvider>(context, listen: false);
      final eventProvider =
      Provider.of<EventProvider>(context, listen: false);
      feedbackProvider.userAnswers  = {};
      await feedbackProvider.getFeedback(widget.eventId);
      await eventProvider.fetchEventDetail(widget.eventId);
    });
  }

  Widget _buildSingleChoice(String questionId, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: options.map((option) {
        int index = options.indexOf(option);
        return Row(
          children: [
            SizedBox(
              width: 20.w,
              child: Radio<int>(
                fillColor:
                WidgetStateColor.resolveWith((states) => AppColors.secondary),
                value: index,
                groupValue: provider.selectedIndexes[questionId],
                onChanged: (value) {
                  setState(() {
                    log("this is value $option");
                    provider.selectedIndexes[questionId] = value;
                    provider.selectedValues[questionId] = option;
                    provider.userAnswers[questionId] =option;

                  });
                },
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              option,
              style: GoogleFonts.montserrat(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.blackBlue),
            ),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildMultiChoice(String questionId, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: options.map((option) {
        int index = options.indexOf(option);
        bool isSelected = (provider.userAnswers[questionId] as List?)?.contains(index) ??
            false;
        return Row(
          children: [
            SizedBox(
              width: 20.w,
              child: Checkbox(
                checkColor: AppColors.secondary,
             side: BorderSide(color: AppColors.secondary, width: 2.sp),
                fillColor:
                WidgetStateProperty.all(AppColors.white
                ),
                value: isSelected,
                onChanged: (bool? value) {
                  setState(() {
                    if (value == true) {
                      if (provider.userAnswers[questionId] == null) {
                        provider.userAnswers[questionId] = <int>[];
                      }
                      (provider.userAnswers[questionId] as List<int>).add(index);
                    } else {
                      (provider.userAnswers[questionId] as List<int>).remove(index);
                    }
                  });
                },
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              option,
              style: GoogleFonts.montserrat(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.blackBlue),
            ),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildTextInput(String questionId) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondary),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: TextFormField(
controller: textQuestion,
        maxLines: 4,
        cursorColor: AppColors.grey,
        style: GoogleFonts.montserrat(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: AppColors.grey),
        decoration: InputDecoration(
          hintText: "Type your response...",

          hintStyle: GoogleFonts.montserrat(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.grey),
          contentPadding: EdgeInsets.all(10.r),
          border: InputBorder.none,
        ),
        onChanged: (value) {
          setState(() {
            provider.userAnswers[questionId] = value;
          });
        },
      ),
    );
  }

  Widget _buildYesNoToggle(String questionId, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: options.map((option) {
        int index = options.indexOf(option);
        int? selected = provider.selectedIndexes[questionId];
        return Row(
          children: [
            SizedBox(
              width: 20.w,
              child: Radio<int>(
                fillColor: WidgetStateColor.resolveWith(
                        (states) => AppColors.secondary),
                value: index,
                groupValue: selected,
                onChanged: (value) {
                  setState(() {
                    log("this is value $option");
                    provider.selectedIndexes[questionId] = value;
                    provider.selectedValues[questionId] = option;
                    // Utils.toastMessage("this is Selected Value $option");
                    provider.userAnswers[questionId] = option;
                  });
                },
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              option,
              style: GoogleFonts.montserrat(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.blackBlue),
            ),
          ],
        );
      }).toList(),
    );
  }

  void _submitFeedback() {
    log("User Answers: ${provider.userAnswers}");
    // TODO: Send data back to server or process it
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: 'Review'),
      body: SingleChildScrollView(
        child: Consumer<FeedbackProvider>(
          builder: (context, feedbackProvider, child) {
            final dataList = feedbackProvider.completeFeedbackList?.data1;

            if (feedbackProvider.isLoading) {
              return Center(child: CircularProgressIndicator());
            }

            if (dataList == null || dataList.isEmpty) {
              return Center(child: Text("No feedback available."));
            }

            final feedbackEntry = dataList.first;

            return Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Consumer<EventProvider>(
                    builder: (context, eventProvider, child) {
                      final eventDetail = eventProvider.eventDetailModel;
                      return Container(
                        padding: EdgeInsets.all(16.r),
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(

                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex : 2,
                                  child: Text(
                                    eventDetail?.title ?? "N/a ",
                                    maxLines: null,
                                    style: GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w600, color: AppColors.blackBlue),
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: AppColors.green,
                                      borderRadius: BorderRadius.circular(4.0),
                                    ),
                                    child: Center(
                                      child: Text(
                                       eventDetail?.category?.name ?? "General Event",
                                        style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12.sp),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 15.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Date & time',
                                  style: GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w600, color: AppColors.blackBlue),
                                ),
                                // Text(
                                //   "${eventDetail?.time} ${changeDateYMD(eventDetail?.date ?? "")}",
                                //   style: GoogleFonts.poppins(fontSize: 12.sp, fontWeight: FontWeight.w500, color: AppColors.grey),
                                // ),
                                Text(
                                  "${changeDateDMY(eventDetail?.date ?? DateTime.now().toUtc().toString())}",
                                  style: GoogleFonts.poppins(fontSize: 12.sp, fontWeight: FontWeight.w500, color: AppColors.grey),
                                ),
                              ],
                            ),
                            SizedBox(height: 15.h),
                            Text(
                              'Brief Description',
                              style: GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w600, color: AppColors.blackBlue),
                            ),
                            SizedBox(height: 5.h),
                            Text(
                              eventDetail?.description ?? "N/a",
                              style: GoogleFonts.poppins(fontSize: 12.sp, color: AppColors.grey, fontWeight: FontWeight.normal),
                            ),
                          ],
                        ),
                      );
                    },

                  ),
                  // Text(
                  //   "Please answer the following questions:",
                  //   style: GoogleFonts.montserrat(
                  //       fontSize: 16.sp,
                  //       fontWeight: FontWeight.bold),
                  // ),
                  SizedBox(height: 20.h),
                  for (var qna in feedbackEntry.qna ?? [])
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(10.r),
                      margin: EdgeInsets.only(bottom: 20.h),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(8.0),
                        boxShadow: [
                          BoxShadow(
                              color: AppColors.black.withOpacity(.3),
                              offset: Offset(0, 0),
                              blurRadius: 6.r)
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${feedbackEntry.qna!.indexOf(qna) + 1}. ${qna.question}",
                            style: GoogleFonts.montserrat(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.blackBlue),
                          ),
                          SizedBox(height: 8.h),
                          if (qna.type == "single_choice")
                            _buildSingleChoice(qna.sId!, qna.option ?? []),
                          if (qna.type == "multi_choice")
                            _buildMultiChoice(qna.sId!, qna.option ?? []),
                          if (qna.type == "text")
                            _buildTextInput(qna.sId!),
                          if (qna.type == "yes_no")
                            _buildYesNoToggle(qna.sId!, ["Yes", "No"]),
                        ],
                      ),
                    ),
                  provider.isButtonLoading ? Center(child: CircularProgressIndicator(),):BahamasButton(
                    radius: BorderRadius.circular(100.r),
                    onTap: () {
                      if(textQuestion.text == "") {
                        Utils.toastMessage("Please Answer All Question");
                      }
                      else{
                      feedbackProvider.submitFeedback(widget.eventId);}
                    },
                    // onTap: _submitFeedback,
                    buttonText: 'Submit Feedback',
                  ),
                  SizedBox(height: 30.h),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}