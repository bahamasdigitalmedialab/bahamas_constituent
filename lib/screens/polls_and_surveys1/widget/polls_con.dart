//
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// import '../../../components/bahamas_button.dart';
// import '../../../components/bahamas_text_widget.dart';
// import '../../../small-widgets/app_assets.dart';
// import '../../../small-widgets/app_colors.dart';
// import 'create_polls.dart';
//
// class PollsContainers extends StatelessWidget {
//   const PollsContainers({
//     super.key,
//     required this.data,
//     required this.index,
//   });
//   final dynamic data;
//   final int index;
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Column(
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text("Poll ${(index + 1).toString().padLeft(2, '0')}", style: GoogleFonts.poppins(color: AppColors.blackBlue, fontSize: screenWidth * 0.035, fontWeight: FontWeight.w700)),
//             Container(
//               padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.025, vertical: screenHeight * 0.006),
//               decoration: BoxDecoration(borderRadius: BorderRadius.circular(screenWidth * 0.012), color: AppColors.green),
//               child: Center(
//                 child: Text("You haven’t voted on this Poll", style: GoogleFonts.poppins(color: AppColors.white, fontSize: screenWidth * 0.025, fontWeight: FontWeight.w600)),
//               ),
//             )
//           ],
//         ),
//         SizedBox(height: screenHeight * 0.012),
//         GestureDetector(
//           onTap: (){
//             Navigator.push(context,MaterialPageRoute(builder: (context)=>CreatePollsScreen()));
//           },
//           child: Container(
//             padding: EdgeInsets.all(screenWidth * 0.025),
//             margin: EdgeInsets.only(bottom: screenHeight * 0.024),
//             decoration: BoxDecoration(
//               color: AppColors.white,
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.2),
//                   blurRadius: 4,
//                   offset: Offset(0, 0),
//                 ),
//               ],
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Container(
//                       padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.0725, vertical: screenHeight * 0.005),
//                       decoration: BoxDecoration(
//                           border: Border.all(color: data == "Inactive" ? AppColors.secondary : AppColors.green, width: screenWidth * 0.0025),
//                           color: data == "Inactive" ? AppColors.secondary.withOpacity(.1) : AppColors.green.withOpacity(.1),
//                           borderRadius: BorderRadius.circular(screenWidth * 0.07)),
//                       child: Center(
//                         child: BahamasTextWidget(text: data, color: AppColors.black, fontSize: screenWidth * 0.03, fontWeight: FontWeight.w700),
//                       ),
//                     ),
//                     const Spacer(),
//                     BahamasTextWidget(text: "Total 140 Votes", color: AppColors.blackBlue, fontSize: screenWidth * 0.025, fontWeight: FontWeight.w700),
//                   ],
//                 ),
//                 SizedBox(height: screenHeight * 0.01),
//                 BahamasTextWidget(
//                     text: "How satisfied are you with the current public transportation system ?",
//                     textAlign: TextAlign.start,
//                     color: AppColors.blackBlue,
//                     fontSize: screenWidth * 0.035,
//                     fontWeight: FontWeight.w500),
//                 SizedBox(height: screenHeight * 0.01),
//                 Stack(
//                   children: [
//                     Container(
//                       height: screenHeight * 0.048,
//                       width: screenWidth - screenWidth * 0.08,
//                       decoration: BoxDecoration(
//                         color: AppColors.primary.withOpacity(.1),
//                         borderRadius: BorderRadius.circular(screenWidth * 0.025),
//                       ),
//                     ),
//                     Container(
//                       height: screenHeight * 0.048,
//                       width: (screenWidth - screenWidth * 0.08) * .6,
//                       decoration: BoxDecoration(
//                         color: AppColors.primary,
//                         borderRadius: BorderRadius.circular(screenWidth * 0.025),
//                       ),
//                       child: Center(
//                         child: Text("2 Hours 17 Mins", style: GoogleFonts.poppins(color: AppColors.white, fontSize: screenWidth * 0.03, fontWeight: FontWeight.w700)),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         )
//       ],
//     );
//   }
// }