//
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// import '../../../components/Common_appbar.dart';
// import '../../../components/bahamas_text_widget.dart';
// import '../../../small-widgets/app_assets.dart';
// import '../../../small-widgets/app_colors.dart';
//
// class SurveyDownloadScreen extends StatefulWidget {
//   const SurveyDownloadScreen({super.key});
//
//   @override
//   State<SurveyDownloadScreen> createState() => _SurveyDownloadScreenState();
// }
//
// class _SurveyDownloadScreenState extends State<SurveyDownloadScreen> {
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       appBar: CommonAppbar(title: ' Surveys'),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.only(left: screenWidth * 0.04, right: screenWidth * 0.04, top: screenHeight * 0.024, bottom: screenHeight * 0.096),
//           child: Column(
//             children: [
//               ListView.separated(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 separatorBuilder: (context, index) => SizedBox(height: screenHeight * 0.024),
//                 itemCount: 2,
//                 itemBuilder: (context, index) {
//                   return Container(
//                     padding: EdgeInsets.all(screenWidth * 0.025),
//                     decoration: BoxDecoration(borderRadius: BorderRadius.circular(screenWidth * 0.025), color: AppColors.white, boxShadow: [
//                       BoxShadow(
//                         color: AppColors.black.withOpacity(.3),
//                         offset: const Offset(0, 0),
//                         blurRadius: 6,
//                       )
//                     ]),
//                     child: Column(
//                       children: [
//                         Text('${index + 1}. How satisfied are you with the current public transportation system ?',
//                             style: GoogleFonts.poppins(fontSize: screenWidth * 0.035, fontWeight: FontWeight.w600, color: AppColors.blackBlue)),
//                         SizedBox(height: screenHeight * 0.024),
//                         ListView.separated(
//                           separatorBuilder: (context, index) => SizedBox(height: screenHeight * 0.018),
//                           padding: EdgeInsets.zero,
//                           physics: const NeverScrollableScrollPhysics(),
//                           itemCount: 3,
//                           shrinkWrap: true,
//                           itemBuilder: (context, index) {
//                             return Container(
//                               height: screenHeight * 0.078,
//                               width: double.infinity,
//                               decoration: BoxDecoration(
//                                   border: Border.all(color: AppColors.primary, width: screenWidth * 0.0025), color: AppColors.white, borderRadius: BorderRadius.circular(screenWidth * 0.025)),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     width: screenWidth * 0.025,
//                                     height: screenHeight * 0.078,
//                                     decoration: BoxDecoration(
//                                         color: AppColors.primary,
//                                         borderRadius: BorderRadius.only(
//                                           topLeft: Radius.circular(screenWidth * 0.025),
//                                           bottomLeft: Radius.circular(screenWidth * 0.025),
//                                         )),
//                                   ),
//                                   SizedBox(width: screenWidth * 0.025),
//                                   Padding(
//                                     padding: EdgeInsets.only(right: screenWidth * 0.05, bottom: screenHeight * 0.012, top: screenHeight * 0.012),
//                                     child: Column(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         BahamasTextWidget(text: 'Option 1 (46%)', fontSize: screenWidth * 0.035, fontWeight: FontWeight.w600, color: AppColors.black),
//                                         SizedBox(height: screenHeight * 0.0072),
//                                         Stack(
//                                           children: [
//                                             Container(
//                                               height: screenHeight * 0.0145,
//                                               width: screenWidth * 0.7,
//                                               decoration: BoxDecoration(borderRadius: BorderRadius.circular(screenWidth * 0.025), color: AppColors.secondary.withOpacity(.2)),
//                                             ),
//                                             Container(
//                                               height: screenHeight * 0.0145,
//                                               width: screenWidth * 0.525,
//                                               decoration: BoxDecoration(borderRadius: BorderRadius.circular(screenWidth * 0.025), color: AppColors.secondary),
//                                             ),
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           },
//                         )
//                       ],
//                     ),
//                   );
//                 },
//               ),
//               SizedBox(height: screenHeight * 0.024),
//               InkWell(
//                 onTap: () {},
//                 child: Container(
//                   height: screenHeight * 0.066,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(screenWidth * 0.025), border: Border.all(color: AppColors.black, width: screenWidth * 0.0025)),
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Image.asset(AppAssets.dawalod, width: screenWidth * 0.06, height: screenHeight * 0.029),
//                       SizedBox(width: screenWidth * 0.025),
//                       BahamasTextWidget(
//                         text: 'Download Answer',
//                         color: AppColors.blackBlue,
//                         fontSize: screenWidth * 0.04,
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               SizedBox(height: screenHeight * 0.018),
//               Text("Download the Answer list in Excel format.",
//                   style: GoogleFonts.poppins(fontSize: screenWidth * 0.03, fontWeight: FontWeight.w500, color: AppColors.blackBlue)),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
