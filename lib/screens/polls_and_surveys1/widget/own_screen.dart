//
// import 'package:flutter/material.dart';
//
// import 'own_con.dart';
//
// class OwnScreen extends StatefulWidget {
//   const OwnScreen({super.key});
//
//   @override
//   State<OwnScreen> createState() => _PollsScreenState();
// }
//
// class _PollsScreenState extends State<OwnScreen> {
//   List status = ["Active", "Inactive", "Active", "Active", "Active", "Inactive"];
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//         child: ListView.builder(
//           itemCount: status.length,
//           itemBuilder: (context, index) {
//             var data = status[index];
//             return OwnContainer(data: data,index: index,);
//           },
//         ),
//       ),
//     );
//   }
// }
