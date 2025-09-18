import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../components/bahamas_text_field.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../small-widgets/app_colors.dart';
import '../models/pollsSurveyQuestion_model.dart';
import '../provider/polls_surveys_provider.dart';
class MutliSelectQuestionWidget extends StatelessWidget {
  PollQuestionModel? qna;
  MutliSelectQuestionWidget({super.key, required this.qna});
  @override
  Widget build(BuildContext context) {
    return Consumer<PollsAndSurveysProvider>(builder: (context, pollsAndSurveysProvider, child) {
      return  ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: qna?.options.length,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final qnaOtions = qna?.options;
          // final qnatype = qnaData.data[0];
          final questionId = qna?.id ?? "mq_$index";
          final isSelected = pollsAndSurveysProvider.multiSelectAnswers.containsKey(questionId) &&
              (pollsAndSurveysProvider.multiSelectAnswers[questionId]as List).contains(qna?.options[index]);
          return
            InkWell(
              onTap: () {
                // print((pollsAndSurveysProvider.multiSelectAnswers[questionId]as List)[index]);
                // log(qna!.options[index]);
                pollsAndSurveysProvider.updateMultiSelect(questionId, qna?.options[index] ?? "");
                pollsAndSurveysProvider.getGroupedAns();
                // pollsAndSurveysProvider.updatemultiIndex(questionId, index);
                // pollsAndSurveysProvider.updateSingleSelect(questionId, index);
                // pollsAndSurveysProvider.updateOptionIndex(index) ;
              },
              child: Container(
                  margin: EdgeInsets.only(bottom: index != 3 ? 15.h : 0),
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 11.h),
                  height: 40.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(10.r)),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: BahamasTextWidget(
                        text: qnaOtions![index],
                        color: isSelected ? AppColors.white : AppColors.blackBlue,
                        fontSize: 14.sp, fontWeight: FontWeight.w700),
                  )),
            ) ;

        },
      );
    },

    );
  }
}
class MultiSelectQuestionWidget extends StatelessWidget {
  final PollQuestionModel? qna;

  const MultiSelectQuestionWidget({super.key, required this.qna});

  @override
  Widget build(BuildContext context) {
    return Consumer<PollsAndSurveysProvider>(
      builder: (context, pollsAndSurveysProvider, child) {
        log("multi Select Questions");
        return ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: qna?.options.length ?? 0,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final qnaOptions = qna?.options ?? [];
            final questionId = qna?.id ?? "mq_$index";

            final isSelected =
                pollsAndSurveysProvider.multiSelectAnswers.containsKey(questionId) &&
                    (pollsAndSurveysProvider.multiSelectAnswers[questionId] as List)
                        .contains(qnaOptions[index]);

            return InkWell(
              onTap: () {
                pollsAndSurveysProvider.updateMultiSelect(
                    questionId, qnaOptions[index]);
                pollsAndSurveysProvider.getGroupedAns();
              },
              child: Container(
                margin: EdgeInsets.only(
                    bottom: index != qnaOptions.length - 1 ? 15.h : 0),
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 11.h),
                height: 50.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary.withOpacity(0.1)
                      : AppColors.white,
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.grey,
                  ),
                ),
                child: Row(
                  children: [

                    Checkbox(
                      value: isSelected,
                      activeColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      onChanged: (val) {
                        pollsAndSurveysProvider.updateMultiSelect(
                            questionId, qnaOptions[index]);
                        pollsAndSurveysProvider.getGroupedAns();
                      },
                    ),

                    Expanded(
                      child: BahamasTextWidget(
                        text: qnaOptions[index],
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.blackBlue,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),


                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
class SingleSelectQuestionWidget extends StatelessWidget {
  final PollQuestionModel? qna;

  const SingleSelectQuestionWidget({super.key, required this.qna});

  @override
  Widget build(BuildContext context) {
    return Consumer<PollsAndSurveysProvider>(
      builder: (context, pollsAndSurveysProvider, child) {
        return ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: qna?.options.length ?? 0,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final qnaOptions = qna?.options ?? [];
            final questionId = qna?.id ?? "q_$index";

            final isSelected =
                pollsAndSurveysProvider.singleSelectAnswers.containsKey(questionId) &&
                    pollsAndSurveysProvider.singleSelectAnswers[questionId] ==
                        qnaOptions[index];

            return InkWell(
              onTap: () {
                pollsAndSurveysProvider.updateSingleSelect(
                    questionId, qnaOptions[index]);
              },
              child: Container(
                margin: EdgeInsets.only(
                    bottom: index != qnaOptions.length - 1 ? 15.h : 0),
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 11.h),
                height: 50.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary.withOpacity(0.1)
                      : AppColors.white,
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.grey,
                  ),
                ),
                child: Row(
                  children: [
                    /// Radio always right
                    Radio<String>(
                      value: qnaOptions[index],
                      groupValue:
                      pollsAndSurveysProvider.singleSelectAnswers[questionId],
                      activeColor: AppColors.primary,
                      onChanged: (val) {
                        pollsAndSurveysProvider.updateSingleSelect(
                            questionId, val ?? "");
                      },
                    ),
                    /// Text always left
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: BahamasTextWidget(
                          text: qnaOptions[index],
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.blackBlue,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),



                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
class TextQuestionWidget extends StatelessWidget {
  PollQuestionModel? qna;

  TextQuestionWidget({super.key, required this.qna});

  @override
  Widget build(BuildContext context) {
    return
    Consumer<PollsAndSurveysProvider>(builder: (context, pollsAndSurveysProvider, child) {
      return  BahamasTextFormField(
        onChanged:
            (value) {
          pollsAndSurveysProvider.updateTextAnswer(qna!.id, value);
        },
        maxLines: 4,
        hintText: "Type Your Response....",  border: InputBorder.none,
        contentPadding: EdgeInsets.all(10.r),
      );
    },

    );

  }
}

