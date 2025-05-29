
import 'package:bahamas_constituent/module/health/pages/typeMassage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../components/Common_appbar.dart';
import '../../../small-widgets/app_assets.dart';
import '../widget/health_widgets.dart';

class ReplyScreen extends StatelessWidget {
  const ReplyScreen({super.key});
  void _navigateToNextScreen(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (
          context) => const TypeMassage()),
    );
  }
  Widget _buildReplyItem(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18.0),
      child: Row(
        children: [
          Image.asset(
            AppAssets.men4,
            width: 30,
            height: 30,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                     Text('tobi',style: TextStyle(fontFamily: GoogleFonts.cairo().fontFamily,fontSize: 18,fontWeight: FontWeight.w600,color: Colors.black),),
                    Image.asset(
                      AppAssets.doneIcons2,
                      width: 20,
                      height: 20,
                    ),
                    const SizedBox(
                      width: 7,
                    ),
                    const Text(
                      '7h',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                const Text(
                  'Lorem ipsum dolor sit.',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
         Image.asset(AppAssets.arrowIcons2,width: 16.67,height: 13.33,),
          SizedBox(width: 5,),
          InkWell(
            onTap: () => _navigateToNextScreen(context),
            child:  Text(
              'Reply',
              style: TextStyle(color: Color(0XFF00778B),fontSize: 12,fontWeight: FontWeight.w600,fontFamily: GoogleFonts.montserrat().fontFamily),
            ),
          ),
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Health"),
      body: Padding(
        padding: const EdgeInsets.only(top: 29.0, right: 12.0, left: 12.0),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Card(
                elevation: 1,
                child: Health_widget(),
              ),
              const SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Replies',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      fontFamily: GoogleFonts
                          .cairo()
                          .fontFamily),
                ),
              ),
              const SizedBox(height: 12,),
              _buildReplyItem(context),
              _buildReplyItem(context),
              _buildReplyItem(context),
              _buildReplyItem(context),
            ],
          ),
        ),
      ),
    );
  }
}