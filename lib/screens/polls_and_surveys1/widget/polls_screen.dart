//
// import 'package:bahamas_constituent/screens/polls_and_surveys/widget/polls_con.dart';
// import 'package:flutter/material.dart';
//
// class PollsScreen extends StatefulWidget {
//   const PollsScreen({super.key});
//
//     @override
//     State<PollsScreen> createState() => _PollsScreenState();
//     }
//
//     class _PollsScreenState extends State<PollsScreen> {
//     List status = ["Active", "Inactive", "Active", "Active", "Active", "Inactive"];
//     @override
//     Widget build(BuildContext context) {
//     return Scaffold(
//     body: Padding(
//     padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//     child: ListView.builder(
//     itemCount: status.length,
//     itemBuilder: (context, index) {
//     var data = status[index];
//     return PollsContainers(data: data,index: index,);
//           },
//         ),
//       ),
//     );
//   }
// }
