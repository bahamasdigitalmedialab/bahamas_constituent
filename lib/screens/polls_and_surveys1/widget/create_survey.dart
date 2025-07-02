//
// import 'package:bahamas_constituent/screens/polls_and_surveys/widget/survey_options.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
//
// import '../../../components/Common_appbar.dart';
// import '../../../components/bahamas_button.dart';
// import '../../../components/bahamas_text_widget.dart';
// import '../../../small-widgets/app_colors.dart';
// import '../provider/polls_provider.dart';
//
// class CreateSurveyScreen extends StatefulWidget {
//   const CreateSurveyScreen({super.key});
//
//   @override
//   State<CreateSurveyScreen> createState() => _CreateSurveyScreenState();
// }
//
// class _CreateSurveyScreenState extends State<CreateSurveyScreen> {
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       appBar: CommonAppbar(
//         title: " Surveys",
//         actions: Padding(
//           padding: EdgeInsets.only(right: screenWidth * 0.04),
//           child: Text("01/05",
//               style: GoogleFonts.poppins(
//                   fontSize: screenWidth * 0.035,
//                   fontWeight: FontWeight.w600,
//                   color: AppColors.grey)),
//         ),
//       ),
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04, vertical: screenHeight * 0.024),
//         child: Column(
//           children: [
//             Row(
//               children: [
//                 const Icon(Icons.arrow_back_ios_new_rounded, size: 21, color: AppColors.black),
//                 SizedBox(width: screenWidth * 0.025),
//                 Stack(
//                   children: [
//                     Container(
//                       height: screenHeight * 0.0145,
//                       width: screenWidth * 0.75,
//                       decoration: BoxDecoration(borderRadius: BorderRadius.circular(screenWidth * 0.025), color: AppColors.secondary.withOpacity(.2)),
//                     ),
//                     Container(
//                       height: screenHeight * 0.0145,
//                       width: (screenWidth * 0.75 / 5) * 3,
//                       decoration: BoxDecoration(borderRadius: BorderRadius.circular(screenWidth * 0.025), color: AppColors.secondary),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             SizedBox(height: screenHeight * 0.024),
//             ListView.separated(
//               itemCount: 1,
//               shrinkWrap: true,
//               itemBuilder: (context, index) {
//                 return Column(
//                   children: [
//                     Container(
//                       padding: EdgeInsets.all(screenWidth * 0.025),
//                       decoration: BoxDecoration(borderRadius: BorderRadius.circular(screenWidth * 0.025), color: AppColors.white, boxShadow: [
//                         BoxShadow(
//                           color: AppColors.black.withOpacity(.3),
//                           offset: const Offset(0, 0),
//                           blurRadius: 6,
//                         )
//                       ]),
//                       child: Column(
//                         children: [
//                           Text('How satisfied are you with the current public transportation system ?',
//                               style: GoogleFonts.poppins(fontSize: screenWidth * 0.035, fontWeight: FontWeight.w600, color: AppColors.blackBlue)),
//                           SizedBox(height: screenHeight * 0.024),
//                           Consumer<PollsSurveysProvider>(
//                             builder: (BuildContext context, controller, Widget? child) {
//                               return ListView.builder(
//                                 padding: EdgeInsets.zero,
//                                 itemCount: 4,
//                                 shrinkWrap: true,
//                                 itemBuilder: (context, index) {
//                                   return InkWell(
//                                     onTap: () {
//                                       controller.updateOptionIndex(index);
//                                     },
//                                     child: Container(
//                                         margin: EdgeInsets.only(bottom: index != 3 ? screenHeight * 0.018 : 0),
//                                         padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05, vertical: screenHeight * 0.013),
//                                         height: screenHeight * 0.048,
//                                         width: double.infinity,
//                                         decoration: BoxDecoration(
//                                             color: controller.optionIndex == index ? AppColors.primary : AppColors.primaryLight,
//                                             borderRadius: BorderRadius.circular(screenWidth * 0.025)),
//                                         child: Align(
//                                           alignment: Alignment.centerLeft,
//                                           child: BahamasTextWidget(
//                                               text: 'Option ${index + 1}',
//                                               color: controller.optionIndex == index ? AppColors.white : AppColors.blackBlue,
//                                               fontSize: screenWidth * 0.035,
//                                               fontWeight: FontWeight.w700),
//                                         )),
//                                   );
//                                 },
//                               );
//                             },
//                           )
//                         ],
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.30),
//                     ElevatedButton(
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => SurveyDownloadScreen()),
//                         );
//                       },
//                       style: ElevatedButton.styleFrom(
//                           backgroundColor: Color(0XFF00778B),
//                           textStyle: TextStyle(fontSize: 18),shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(100)
//                       ),
//                           fixedSize: Size(360,55)
//                       ),
//                       child: Text("Next",style:  TextStyle(color: Colors.white,fontSize: 16,
//                           fontWeight: FontWeight.w700,fontFamily: GoogleFonts.montserrat().fontFamily)
//                       ),
//                     ),
//                     SizedBox(height:10),
//                     RichText(
//                       text: TextSpan(
//                         style: TextStyle(color: Colors.black,fontFamily: GoogleFonts.montserrat().fontFamily,fontSize: 11),
//                         children: [
//                           TextSpan(
//                             text: 'Note: ',
//                             style: TextStyle(fontWeight: FontWeight.bold,color: Colors.red),
//                           ),
//                           TextSpan(
//                             text:
//                             'attending this event will earn 10 good citizen points',
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 );
//               },
//               separatorBuilder: (context, index) => SizedBox(height: screenHeight * 0.024),
//             ),
//
//           ],
//         ),
//       ),
//     );
//   }
// }
//
