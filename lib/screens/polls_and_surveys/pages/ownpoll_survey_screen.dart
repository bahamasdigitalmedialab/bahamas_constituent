import 'package:bahamas_constituent/screens/polls_and_surveys/pages/polls_survey_list_details.dart';
import 'package:bahamas_constituent/small-widgets/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../components/bahamas_text_widget.dart';
import '../../../small-widgets/app_colors.dart';
import '../provider/polls_surveys_provider.dart';

class OwnPollsScreen extends StatefulWidget {
  const OwnPollsScreen({super.key});

  @override
  State<OwnPollsScreen> createState() => _OwnPollsScreenState();
}

class _OwnPollsScreenState extends State<OwnPollsScreen> {
  List status = ["Active", "Inactive", "Active", "Active", "Active", "Inactive"];
  // @override
  // void initState() {
  //   // TODO: implement initState
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     final provider = Provider.of<PollsAndSurveysProvider>(context, listen: false);
  //     provider.fetchSurveys();
  //   },);
  //   super.initState();
  // }


  // When user select launching date   if user add 24 august 2025 as start date then 27 aug 2025 as end date then user select can select  21 aug 2025 as end date

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<PollsAndSurveysProvider>(
        builder: (context, pollsAndSurveysProvider, _) {
          final survey =pollsAndSurveysProvider.filteredOwn?.docs ?? [];
          final polls = survey.where((item) => item.type == 'Polls').toList();
          final surveys = survey.where((item) => item.type == 'Survey').toList();
          return pollsAndSurveysProvider.isLoading ? Center(child: CircularProgressIndicator(),):Padding(
            padding: EdgeInsets.only(left: 16.w, right: 16.w,top: 20.h,bottom: 80.h),
            child: RefreshIndicator(
              onRefresh: () => pollsAndSurveysProvider.fetchOwnList(),
              child: ListView(
               // shrinkWrap: true,
               //  physics: AlwaysScrollableScrollPhysics(),
                children: [
                  if(polls.isNotEmpty)
                  Column(
                    children: [
                      Row(children: [
                        Expanded(child: Container(
                            padding: EdgeInsets.symmetric(vertical: 8),
                            color: Colors.red,
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 35.sp),
                              child: Row(mainAxisSize: MainAxisSize.min,
                                children: [
                                  Expanded(flex: 1,
                                      child: Image.asset(AppAssets.groupArrowLeft,fit: BoxFit.cover, )),
                                  Expanded(flex: 1,
                                      child: BahamasTextWidget(text: "Polls", fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white,)),
                                  Expanded(
                                    flex: 1,
                                      child: Image.asset(AppAssets.groupArrowRight)),

                                ],
                              ),
                            ),
                        )),
                      ],),
                      SizedBox(height: 10.h),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: polls.length,
                        itemBuilder: (context, index) {
                          var data = survey[index];
                          return PollsAndSurveyListDetails(index : index + 1,data: data, isPoll: true, text: data.type,isOwn: true,);
                        },
                      ),
                    ],
                  ),
                  if(surveys.isNotEmpty)

                  Column(
                    children: [
                      Row(children: [
                      Expanded(child: Container(
                        padding: EdgeInsets.symmetric(vertical: 8),
                          color: Colors.red,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 35.sp),
                            child: Row(mainAxisSize: MainAxisSize.min,
                              children: [
                                Expanded(flex: 1,
                                    child: Image.asset(AppAssets.groupArrowLeft,fit: BoxFit.cover, )),
                                Expanded(flex: 1,
                                    child: BahamasTextWidget(text: "Surveys", fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white,)),
                                Expanded(
                                    flex: 1,
                                    child: Image.asset(AppAssets.groupArrowRight)),
                              ],
                            ),
                          ),
                      ),
                      ),
                      ],),
                      SizedBox(height: 10.h),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),

                        itemCount: survey.length,
                        itemBuilder: (context, index) {
                          var data = survey[index];
                          return PollsAndSurveyListDetails(index : index + 1,data: data, isPoll: false, text: data.type,isOwn: true,);
                        },
                      ),
                    ],
                  ),
                  if (polls.isEmpty && surveys.isEmpty)
                    Center(
                      child: BahamasTextWidget(text: "No Polls or Surveys Found", fontSize: 16),
                    ),
                  // if(survey.isEmpty)
                  //   SizedBox(height: MediaQuery.of(context).size.height * 0.7,
                  //       child: Center(child: BahamasTextWidget(text: "No Own Poll Survey Found"),)),
                  // if(survey.isNotEmpty)
                  //   ListView.builder(
                  //     shrinkWrap: true,
                  //     physics: NeverScrollableScrollPhysics(),
                  //     itemCount: survey.length,
                  //     itemBuilder: (context, index) {
                  //       var data = survey[index];
                  //       return PollsAndSurveyListDetails(index : index,data: data, isPoll: false, text: data.type,isOwn: true,);
                  //     },
                  //   ),
                ],
              ),
            ),
          );
        },

      ),
    );
  }
}
