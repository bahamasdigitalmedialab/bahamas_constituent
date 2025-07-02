//
// import 'package:bahamas_constituent/screens/polls_and_surveys/widget/own_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// import '../../../components/Common_appbar.dart';
// import '../../../components/bahamas_text_widget.dart';
// import '../../../small-widgets/app_assets.dart';
// import '../../../small-widgets/app_colors.dart';
// import '../provider/polls_provider.dart';
// import '../widget/Surveys_screen.dart';
// import '../widget/add_new_poll.dart';
// import '../widget/create_service.dart';
// import '../widget/polls_screen.dart';
//
// class PollsAndSurveys extends StatefulWidget{
//   const PollsAndSurveys({super.key});
//
//   @override
//   State<PollsAndSurveys> createState() => _PollsAndSurveysScreenState();
// }
//
// class _PollsAndSurveysScreenState extends State<PollsAndSurveys>with TickerProviderStateMixin {
//   @override
//   Widget build(BuildContext context) {
//     TabController tabController = TabController(length: 3, vsync: this);
//     return Scaffold(
//       appBar: CommonAppbar(
//           title: "Polls & Surveys",
//           actions: Padding(
//             padding: EdgeInsets.only(right: 16),
//             child: InkWell(
//               onTap: () {
//                 showDialog(
//                   context: context,
//                   builder: (context) {
//                     return AlertDialog(
//                       contentPadding: EdgeInsets.symmetric(horizontal: 15,vertical: 30),
//                       backgroundColor: AppColors.white,
//                       content: SizedBox(
//                         height: 130,
//                         child: Consumer<PollsSurveysProvider>(
//                           builder: (BuildContext context, controller, Widget? child) {
//                             return Column(
//                               children: [
//                                 InkWell(
//                                   onTap: (){
//                                     controller.updateQueType(true);
//                                   },
//                                   child: Container(
//                                     height: 55,
//                                     width: double.infinity,
//                                     decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(10),
//                                         color: controller.isSingleQue == true ?  AppColors.primary : AppColors.white,
//                                         border: Border.all(color: AppColors.grey)),
//                                     child: Center(
//                                       child: BahamasTextWidget(text: "Single Question", fontSize: 15, fontWeight: FontWeight.w700, color: controller.isSingleQue == true ?  AppColors.white : AppColors.blackBlue),
//                                     ),
//                                   ),
//                                 ),
//                                 SizedBox(height: 20),
//                                 InkWell(
//                                   onTap: (){
//                                     controller.updateQueType(false);
//                                   },
//                                   child: Container(
//                                     height: 55,
//                                     width: double.infinity,
//                                     decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(10),
//                                         color: controller.isSingleQue == false ?  AppColors.primary : AppColors.white, border: Border.all(color: AppColors.grey)),
//                                     child: Center(
//                                       child: BahamasTextWidget(text: "Multi Question", fontSize: 15, fontWeight: FontWeight.w700,color: controller.isSingleQue == false ?  AppColors.white : AppColors.blackBlue),
//                                     ),
//                                   ),
//                                 )
//                               ],
//                             );
//                           },
//                         ),
//                       ),
//                     );
//                   },
//                 );
//               },
//               child: CircleAvatar(backgroundColor: Color(0XFF00778B),
//                 child: Image.asset(
//                   AppAssets.filterIcon,
//                   width: 15,
//                   height: 15,
//                 ),
//               ),
//             ),
//           )),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
//       floatingActionButton: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 15),
//         child: Row(
//           children: [
//             Expanded(
//               flex: 1,
//               child: InkWell(
//                 onTap: () {
//                   Navigator.push(context, MaterialPageRoute(builder: (context)=>AddNewPollScreen()));
//                 },
//                 child: Container(
//                   height: 40,
//                   padding: EdgeInsets.symmetric(vertical: 10),
//                   decoration: BoxDecoration(color: AppColors.secondary, borderRadius: BorderRadius.circular(50)),
//                   child: Center(
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Image.asset(AppAssets.tropy, height: 20, width: 20),
//                         SizedBox(width: 5),
//                         BahamasTextWidget(text: 'Create Poll', fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.white)
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(width: 10),
//             Expanded(
//               flex: 1,
//               child: InkWell(
//                 onTap: () {
//                   Navigator.push(context,MaterialPageRoute(builder: (context)=> CreateServeys()));
//                 },
//                 child: Container(
//                   height: 40,
//                   padding: EdgeInsets.symmetric(vertical: 10),
//                   decoration: BoxDecoration(color: AppColors.secondary, borderRadius: BorderRadius.circular(50)),
//                   child: Center(
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Image.asset(AppAssets.award, height: 20, width: 20),
//                         SizedBox(width: 5),
//                         BahamasTextWidget(text: 'Create Survey', fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.white)
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//       body: Column(
//         children: [
//           TabBar(
//               controller: tabController,
//               indicatorColor: AppColors.secondary,
//               indicatorSize: TabBarIndicatorSize.tab,
//               labelStyle: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.blackBlue),
//               unselectedLabelStyle: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.grey),
//               tabs: [
//                 Tab(child: Text("Polls")),
//                 Tab(child: Text("Surveys")),
//                 Tab(child: Text("Own")),
//               ]),
//           Expanded(
//             child: TabBarView(controller: tabController, children: [
//               PollsScreen(),
//               SurveysScreen(),
//               OwnScreen()
//             ]),
//           )
//         ],
//       ),
//     );
//   }
// }
