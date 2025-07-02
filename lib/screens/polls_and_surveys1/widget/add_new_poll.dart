//
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// import '../../../components/Common_appbar.dart';
// import '../../../components/bahamas_button.dart';
// import '../../../components/bahamas_text_field.dart';
// import '../../../components/bahamas_text_widget.dart';
// import '../../../components/sizes_box.dart';
// import '../../../small-widgets/app_assets.dart';
// import '../../../small-widgets/app_colors.dart';
//
// class AddNewPollScreen extends StatefulWidget {
//   const AddNewPollScreen({super.key});
//
//   @override
//   _AddNewPollScreenState createState() => _AddNewPollScreenState();
// }
//
// class _AddNewPollScreenState extends State<AddNewPollScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _pollNameController = TextEditingController();
//   final _descriptionController = TextEditingController();
//   String _selectedQuestionType = 'Radio';
//   final List<String> _questions = ['Question 01', 'Question 02'];
//   String _showResultsOption = 'After each entry';
//
//   @override
//   void dispose() {
//     _pollNameController.dispose();
//     _descriptionController.dispose();
//     super.dispose();
//   }
//
//   void _addQuestion() {
//     setState(() {
//       _questions.add('Question ${(_questions.length + 1).toString().padLeft(2, '0')}');
//     });
//   }
//
//   void _removeQuestion(int index) {
//     setState(() {
//       _questions.removeAt(index);
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CommonAppbar(title: "Add New Poll"),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(12.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: <Widget>[
//               BahamasTextFormField(
//                 label: "Poll Name",
//                 hintText: "Enter Poll Name",
//               ),
//               const SizedBox(height: 10),
//               Padding(
//                 padding: const EdgeInsets.only(
//                     right: 12, top: 6, bottom: 8),
//                 child: BahamasTextWidget(
//                   text: "Small Description",
//                   fontSize: 14,
//                   fontWeight: FontWeight.w600,
//                   color: AppColors.blackBlue,
//                 ),
//               ),
//               Container(
//                 width: w,
//                 height: 130,
//                 padding: EdgeInsets.all(20),
//                 decoration: BoxDecoration(
//                   color: AppColors.white,
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.grey.withOpacity(0.4),
//                       blurRadius: 4,
//                       offset: Offset(0, 0),
//                     ),
//                   ],
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     hSizedBox1,
//                     BahamasTextWidget(
//                       text: "Enter small Description",
//                       fontSize: 14,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.grey.shade600,
//                     ),
//                   ]
//                 ),
//               ),
//               SizedBox(height: 2,),
//               Align(alignment: Alignment.topRight,
//                   child: Text("150/250",style: TextStyle(color: Colors.grey),)),
//               SizedBox(height: 16,),
//               BahamasTextFormField(
//                 label: "Select Question Type ",
//                 hintText: "Radio",
//                 suffixIcon: Icon(Icons.keyboard_arrow_down_outlined),
//               ),
//               SizedBox(height: 10,),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text("Add Question",style: TextStyle(fontSize: 16),),
//                   Image.asset(AppAssets.cross2,width: 24,height: 24,)
//                 ],
//               ),
//               BahamasTextFormField(
//                 hintText: "Add Question",
//               ),
//               SizedBox(height: 10,),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text("Question 1",style: TextStyle(fontSize: 16),),
//                   Image.asset(AppAssets.verctorDelete)
//                 ],
//               ),
//               BahamasTextFormField(
//                 hintText: " Add Question ",
//               ),
//               SizedBox(height: 10,),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text("Question 2",style: TextStyle(fontSize: 16),),
//                   Image.asset(AppAssets.verctorDelete)
//                 ],
//               ),
//               BahamasTextFormField(
//                 hintText: " Add Question ",
//               ),
//               SizedBox(height: 10,),
//               Row(
//                 children: [
//                   Expanded(
//                     child: BahamasTextFormField(
//                       label: "Launch Date ",
//                       hintText: "Start",
//                       suffixIcon: SizedBox(
//                         width: 20,
//                         height: 20,
//                         child: Center(child: Image.asset(AppAssets.watch,height: 20,width: 20,color: Color(0XFF555555),)),
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 8,),
//                   Expanded(
//                     child: BahamasTextFormField(
//                       label: "closing Date",
//                       hintText: "End",
//                       suffixIcon: SizedBox(
//                         width: 20,
//                         height: 20,
//                         child: Center(child: Image.asset(AppAssets.watch,height: 20,width: 20,color: Color(0XFF555555),)),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),  SizedBox(height: 10,),
//               BahamasTextFormField(
//                 label: "Show Result",
//                 hintText: "After each entry",
//                 suffixIcon: Icon(Icons.keyboard_arrow_down_sharp),
//               ),
//                 BahamasTextFormField(
//                   label: "Choose Target Audience  ",
//                   hintText: "My Constituency only",
//                   suffixIcon: Icon(Icons.keyboard_arrow_down_sharp),
//                 ),
//                 SizedBox(height: 10,),
//               BahamasButton(
//                 height: 60,
//                 radius: BorderRadius.circular(98),
//                 width: MediaQuery.of(context).size.width,
//                 onTap: () {
//                 },
//                 buttonText: "Launch",
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
