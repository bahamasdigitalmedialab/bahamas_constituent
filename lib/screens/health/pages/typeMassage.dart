import 'package:bahamas_constituent/screens/health/pages/editThread.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../components/Common_appbar.dart';
import '../../../components/bahamas_button.dart';
import '../../../components/bahamas_text_field.dart';
import '../../../small-widgets/app_assets.dart';
import '../widget/health_widgets.dart';

class TypeMassage extends StatelessWidget {
  const TypeMassage({super.key});

  void _showMenuBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        final screenHeight = MediaQuery.of(context).size.height;
        final screenWidth = MediaQuery.of(context).size.width;

        return Container(
          height: screenHeight * 0.25,
          padding: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.only(top: 12.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                GestureDetector(
                  onTap: () {
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(builder: (context) => EditThreadScreen()),
                    // );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.edit),
                      const SizedBox(width: 9),
                      const Text('Edit', style: TextStyle(fontSize: 16)),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Column(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        _showDeleteConfirmationDialog(context);
                      },
                      style: ElevatedButton.styleFrom(
                        foregroundColor: const Color(0XFF00778B),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25.0),
                          side: const BorderSide(color: Colors.grey),
                        ),
                        fixedSize: Size(screenWidth * 0.85, screenHeight * 0.06),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            AppAssets.deletemenu,
                            color: const Color(0XFF00778B),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            "Delete",
                            style: TextStyle(color: Color(0XFF00778B)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
    );
  }
  Future<void> _showDeleteConfirmationDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        final screenWidth = MediaQuery.of(context).size.width;
        final screenHeight = MediaQuery.of(context).size.height;

        return AlertDialog(
          content: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Image.asset(AppAssets.deleteIcon,width: screenWidth * 0.25,height: screenHeight * 0.12,),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Are You sure?",
                      style: TextStyle(
                          color: Color(0XFF0D0221),
                          fontSize: screenWidth * 0.05,
                          fontWeight: FontWeight.w600,
                          fontFamily: GoogleFonts.montserrat().fontFamily
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Are you sure you want to Delete this comment?",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0XFF555555),
                          fontSize: screenWidth * 0.035,fontFamily:GoogleFonts.montserrat().fontFamily,fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Image.asset(AppAssets.deleteMenuIcon,width: screenWidth * 0.05,height: screenHeight * 0.025,),
                ),
              ),
            ],
          ),
          actions: [
            Center(
              child: BahamasButton(
                height: screenHeight * 0.05,
                radius: BorderRadius.circular(50),
                width: screenWidth * 0.4,
                onTap: () {
                  Navigator.pop(context);
                },
                buttonText: "Yes, confirm",
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: CommonAppbar(title: "Health"),
      body: Padding(
        padding: EdgeInsets.only(top: screenHeight * 0.035, right: screenWidth * 0.03, left: screenWidth * 0.03),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(elevation: 1, child: Health_widget()),
              SizedBox(height: screenHeight * 0.012),
              Padding(
                padding: const EdgeInsets.all(4.0),
                child: Text(
                  'Replies',
                  style: TextStyle(
                    fontSize: screenWidth * 0.03,
                    fontWeight: FontWeight.w700,
                    fontFamily: GoogleFonts.montserrat().fontFamily,
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.015),
              Padding(
                padding: const EdgeInsets.all(2.0),
                child: Row(
                  children: [
                    Image.asset(AppAssets.men4, width: screenWidth * 0.075, height: screenHeight * 0.035),
                    SizedBox(width: screenWidth * 0.015),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'tobi (MP)',
                                style: TextStyle(
                                    fontFamily:GoogleFonts.montserrat().fontFamily,
                                    fontWeight: FontWeight.w700,
                                    fontSize: screenWidth * 0.038,
                                    color: Color(0XFF0D0221)
                                ),
                              ),
                              Image.asset(
                                AppAssets.doneIcons2,
                                width: screenWidth * 0.04,
                                height: screenHeight * 0.018,
                              ),
                              SizedBox(width: screenWidth * 0.018),
                              Text(
                                '7h',
                                style: TextStyle(color: Colors.grey,),
                              ),
                            ],
                          ),
                          SizedBox(height: screenHeight * 0.003),
                          Text(
                            'Lorem ipsum dolor sit amet consectetur. ',
                            style: TextStyle(color: Color(0XFF0D0221),fontSize: screenWidth * 0.03,fontWeight: FontWeight.w400,fontFamily: GoogleFonts.montserrat().fontFamily),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.025),
                    InkWell(
                      onTap: () => _showMenuBottomSheet(context),
                      child: Image.asset(AppAssets.menu,width: 28,height: 2.99,),
                    ),
                  ],
                ),
              ),
              SizedBox(height: screenHeight * 0.04),
              Padding(
                padding: const EdgeInsets.all(6.0),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      flex: 5,
                      child: BahamasTextFormField(hintText: "Type a massage"),
                    ),
                    SizedBox(width: screenWidth * 0.015),
                    Expanded(
                      flex: 1,
                      child:
                      InkWell(
                        onTap: () {
                        },
                        child: Container(
                          width: 40,
                          height: 50,
                          decoration: BoxDecoration(
                            color: const Color(0XFF00778B),
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          child: Center(
                            child: Image.asset(
                              AppAssets.send,
                              width: screenWidth * 0.05,
                              height: screenHeight * 0.023,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}