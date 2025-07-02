// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// import '../../../components/bahamas_button.dart';
// import '../../../components/bahamas_text_widget.dart';
// import '../../../small-widgets/app_assets.dart';
// import '../../../small-widgets/app_colors.dart';
//
// class OwnContainer extends StatelessWidget {
//   const OwnContainer({super.key, required this.data, required this.index});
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
//             Text(
//               "Own ${(index + 1).toString().padLeft(2, '0')}",
//               style: GoogleFonts.poppins(
//                 color: AppColors.blackBlue,
//                 fontSize: screenWidth * 0.035,
//                 fontWeight: FontWeight.w700,
//               ),
//             ),
//             Container(
//               padding: EdgeInsets.symmetric(
//                 horizontal: screenWidth * 0.025,
//                 vertical: screenHeight * 0.006,
//               ),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(screenWidth * 0.012),
//                 color: AppColors.green,
//               ),
//               child: Center(
//                 child: Text(
//                   "You haven’t voted on this Poll",
//                   style: GoogleFonts.poppins(
//                     color: AppColors.white,
//                     fontSize: screenWidth * 0.025,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//         SizedBox(height: screenHeight * 0.012),
//         GestureDetector(
//           onTap: () {
//             // Your onTap logic here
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
//                       padding: EdgeInsets.symmetric(
//                         horizontal: screenWidth * 0.0725,
//                         vertical: screenHeight * 0.005,
//                       ),
//                       decoration: BoxDecoration(
//                         border: Border.all(
//                           color:
//                           data == "Inactive"
//                               ? AppColors.secondary
//                               : AppColors.green,
//                           width: screenWidth * 0.0025,
//                         ),
//                         color:
//                         data == "Inactive"
//                             ? AppColors.secondary.withOpacity(.1)
//                             : AppColors.green.withOpacity(.1),
//                         borderRadius: BorderRadius.circular(screenWidth * 0.07),
//                       ),
//                       child: Center(
//                         child: BahamasTextWidget(
//                           text: data,
//                           color: AppColors.black,
//                           fontSize: screenWidth * 0.03,
//                           fontWeight: FontWeight.w700,
//                         ),
//                       ),
//                     ),
//                     const Spacer(),
//                     BahamasTextWidget(
//                       text: "Total 140 Votes",
//                       color: AppColors.blackBlue,
//                       fontSize: screenWidth * 0.025,
//                       fontWeight: FontWeight.w700,
//                     ),
//                     SizedBox(width: screenWidth * 0.025),
//                     PopupMenuButton(
//                       color: AppColors.white,
//                       offset: const Offset(0, 40),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       onSelected: (value) {
//                         if (value == 0) {
//                           // Handle Edit action
//                         } else if (value == 1) {
//                           showDialog(
//                             context: context,
//                             builder: (BuildContext context) {
//                               return AlertDialog(
//                                 contentPadding: EdgeInsets.only(
//                                   top: screenHeight * 0.012,
//                                   left: screenWidth * 0.05,
//                                   right: screenWidth * 0.05,
//                                 ),
//                                 backgroundColor: AppColors.white,
//                                 content: SizedBox(
//                                   height: screenHeight * 0.3,
//                                   child: Column(
//                                     mainAxisSize: MainAxisSize.min, // Use min to fit content
//                                     crossAxisAlignment: CrossAxisAlignment.center,
//                                     children: [
//                                       Row(
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                         children: [
//                                           SizedBox( // Spacer to align content
//                                             height: screenHeight * 0.036,
//                                             width: screenWidth * 0.075,
//                                           ),
//                                           Image.asset(
//                                             AppAssets.frameBlock1,
//                                             height: screenWidth * 0.25,
//                                             width: screenWidth * 0.25,
//                                           ),
//                                           InkWell(
//                                             onTap: () {
//                                               Navigator.of(context).pop();
//                                             },
//                                             child: Image.asset(
//                                               AppAssets.vectorCross,
//                                               height: screenWidth * 0.0730,
//                                               width: screenWidth * 0.0730,
//                                               fit: BoxFit.fill,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                       SizedBox(height: screenHeight * 0.012),
//                                       BahamasTextWidget(
//                                         text: "Are you sure?",
//                                         fontSize: screenWidth * 0.045,
//                                         fontWeight: FontWeight.w600,
//                                         color: AppColors.blackBlue,
//                                       ),
//                                       SizedBox(height: screenHeight * 0.012,),
//                                       BahamasTextWidget(
//                                         text: "Do you want to deactivate this poll",
//                                         fontSize: screenWidth * 0.0375,
//                                         fontWeight: FontWeight.w400,
//                                         color: AppColors.grey,
//                                       ),
//                                       SizedBox(height: screenHeight * 0.018),
//                                       Padding(
//                                         padding: EdgeInsets.symmetric(
//                                           horizontal: screenWidth * 0.1125,
//                                         ),
//                                         child: BahamasButton(
//                                           height: screenHeight * 0.048,
//                                           textStyle: GoogleFonts.montserrat(
//                                             fontSize: screenWidth * 0.035,
//                                             fontWeight: FontWeight.w700,
//                                             color: AppColors.white,
//                                           ),
//                                           radius: BorderRadius.circular(
//                                             screenWidth * 0.125,
//                                           ),
//                                           onTap: () {
//                                             Navigator.of(context).pop(); // Close dialog on confirm
//                                           },
//                                           buttonText: 'Yes, Confirm',
//                                           width: double.infinity, // Changed to double.infinity
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               );
//                             },
//                           );
//                         } else if (value == 2) {
//                           showDialog(
//                             context: context,
//                             builder: (BuildContext context) {
//                               return AlertDialog(
//                                 contentPadding: EdgeInsets.symmetric(
//                                   vertical: screenHeight * 0.012,
//                                   horizontal: screenWidth * 0.025,
//                                 ),
//                                 backgroundColor: AppColors.white,
//                                 content: SizedBox(
//                                   height: screenHeight * 0.3,
//                                   child: Column(
//                                     mainAxisSize: MainAxisSize.min, // Use min to fit content
//                                     crossAxisAlignment: CrossAxisAlignment.center,
//                                     children: [
//                                       Row(
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                         children: [
//                                           SizedBox( // Spacer to align content
//                                             height: screenHeight * 0.036,
//                                             width: screenWidth * 0.075,
//                                           ),
//                                           Image.asset(
//                                             AppAssets.deleteIcon,
//                                             height: screenWidth * 0.25,
//                                             width: screenWidth * 0.25,
//                                           ),
//                                           InkWell(
//                                             onTap: () {
//                                               Navigator.of(context).pop();
//                                             },
//                                             child: Image.asset(
//                                               AppAssets.vectorCross,
//                                               height: screenWidth * 0.0730,
//                                               width: screenWidth * 0.0730,
//                                               fit: BoxFit.fill,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                       SizedBox(height: screenHeight * 0.012),
//                                       BahamasTextWidget(
//                                         text: "Are you sure?",
//                                         fontSize: screenWidth * 0.05,
//                                         fontWeight: FontWeight.w600,
//                                         color: AppColors.blackBlue,
//                                       ),
//                                       BahamasTextWidget(
//                                         text: "Are you sure you want to Delete this ?",
//                                         fontSize: screenWidth * 0.04,
//                                         fontWeight: FontWeight.w400,
//                                         color: AppColors.grey,
//                                       ),
//                                       SizedBox(height: screenHeight * 0.018),
//                                       Padding(
//                                         padding: EdgeInsets.symmetric(
//                                           horizontal: screenWidth * 0.1125,
//                                         ),
//                                         child: BahamasButton(
//                                           height: screenHeight * 0.048,
//                                           textStyle: GoogleFonts.montserrat(
//                                             fontSize: screenWidth * 0.035,
//                                             fontWeight: FontWeight.w700,
//                                             color: AppColors.white,
//                                           ),
//                                           radius: BorderRadius.circular(
//                                             screenWidth * 0.125,
//                                           ),
//                                           onTap: () {
//                                             Navigator.of(context).pop(); // Close dialog on confirm
//                                           },
//                                           buttonText: 'Yes, Confirm',
//                                           width: double.infinity, // Changed to double.infinity
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               );
//                             },
//                           );
//                         }
//                       },
//                       itemBuilder:
//                           (context) => [
//                         PopupMenuItem(
//                           height: screenHeight * 0.053,
//                           value: 0,
//                           child: Column(
//                             children: [
//                               Row(
//                                 children: [
//                                   Image.asset(
//                                     AppAssets.edit,
//                                     height: screenWidth * 0.075,
//                                     width: screenWidth * 0.075,
//                                   ),
//                                   SizedBox(width: screenWidth * 0.02),
//                                   BahamasTextWidget(
//                                     text: "Edit   ",
//                                     fontSize: screenWidth * 0.035,
//                                     fontWeight: FontWeight.w600,
//                                     color: AppColors.black,
//                                   ),
//                                 ],
//                               ),
//                               SizedBox(height: screenHeight * 0.012),
//                               Container(
//                                 height: screenHeight * 0.0012,
//                                 width: double.infinity,
//                                 color: AppColors.blackBlue,
//                               ),
//                             ],
//                           ),
//                         ),
//                         PopupMenuItem(
//                           height: screenHeight * 0.053,
//                           value: 1,
//                           child: Column(
//                             children: [
//                               Row(
//                                 children: [
//                                   Image.asset(
//                                     AppAssets.mail,
//                                     height: screenWidth * 0.075,
//                                     width: screenWidth * 0.075,
//                                   ),
//                                   SizedBox(width: screenWidth * 0.02),
//                                   BahamasTextWidget(
//                                     text: "Active",
//                                     fontSize: screenWidth * 0.035,
//                                     fontWeight: FontWeight.w600,
//                                     color: AppColors.black,
//                                   ),
//                                 ],
//                               ),
//                               SizedBox(height: screenHeight * 0.012),
//                               Container(
//                                 height: screenHeight * 0.0012,
//                                 width: double.infinity,
//                                 color: AppColors.blackBlue,
//                               ),
//                             ],
//                           ),
//                         ),
//                         PopupMenuItem(
//                           height: screenHeight * 0.043,
//                           value: 2,
//                           child: Row(
//                             children: [
//                               Image.asset(
//                                 AppAssets.dele,
//                                 height: screenWidth * 0.075,
//                                 width: screenWidth * 0.075,
//                               ),
//                               SizedBox(width: screenWidth * 0.02),
//                               BahamasTextWidget(
//                                 text: "Delete",
//                                 fontSize: screenWidth * 0.035,
//                                 fontWeight: FontWeight.w600,
//                                 color: AppColors.blackBlue,
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                       child: Image.asset(
//                         AppAssets.filter,
//                         width: screenWidth * 0.05,
//                         height: screenHeight * 0.024,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: screenHeight * 0.01),
//                 BahamasTextWidget(
//                   text:
//                   "How satisfied are you with the current public transportation system ?",
//                   textAlign: TextAlign.start,
//                   color: AppColors.blackBlue,
//                   fontSize: screenWidth * 0.035,
//                   fontWeight: FontWeight.w500,
//                 ),
//                 SizedBox(height: screenHeight * 0.01),
//                 Stack(
//                   children: [
//                     Container(
//                       height: screenHeight * 0.048,
//                       width: screenWidth - screenWidth * 0.08,
//                       decoration: BoxDecoration(
//                         color: AppColors.primary.withOpacity(.1),
//                         borderRadius: BorderRadius.circular(
//                           screenWidth * 0.025,
//                         ),
//                       ),
//                     ),
//                     Container(
//                       height: screenHeight * 0.048,
//                       width: (screenWidth - screenWidth * 0.08) * .6,
//                       decoration: BoxDecoration(
//                         color: AppColors.primary,
//                         borderRadius: BorderRadius.circular(
//                           screenWidth * 0.025,
//                         ),
//                       ),
//                       child: Center(
//                         child: Text(
//                           "2 Hours 17 Mins",
//                           style: GoogleFonts.poppins(
//                             color: AppColors.white,
//                             fontSize: screenWidth * 0.03,
//                             fontWeight: FontWeight.w700,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//         if (index == 1)
//           Padding(
//             padding: const EdgeInsets.only(bottom: 12),
//             child: Container(
//               width: screenWidth * 0.94,
//               height: screenHeight * 0.045,
//               color: Colors.orange[700],
//               padding: EdgeInsets.symmetric( horizontal: screenWidth * 0.04),
//               child: Row(
//                 children: [
//                   Row(
//                     children: List.generate(7,
//                           (index) =>
//                           Icon(
//                             Icons.arrow_back_ios,
//                             color: Colors.white.withOpacity(0.25 + (index * 0.1)),
//                             size: screenWidth * 0.040,
//                           ),
//                     ),
//                   ),
//                   SizedBox(width: screenWidth * 0.035),
//                   Text(
//                     'Surveys',
//                     style: TextStyle(
//                         fontWeight: FontWeight.w700,
//                         color: Colors.white,
//                         fontSize: 18, // Responsive font size
//                         fontFamily: GoogleFonts.montserrat().fontFamily
//                     ),
//                   ),
//                   SizedBox(width: screenWidth * 0.035), // Responsive SizedBox
//                   Row(
//                     children: List.generate(7,
//                           (index) => Icon(
//                         Icons.arrow_forward_ios,
//                         color: Colors.white.withOpacity(1.0 - (index * 0.1)), // Adjust opacity spread
//                         size: screenWidth * 0.040, // Responsive size
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           )
//       ],
//     );
//   }
// }