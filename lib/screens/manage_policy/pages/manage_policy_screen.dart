import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../components/Common_appbar.dart';
import '../../../components/bahamas_button.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../small-widgets/app_assets.dart';
import '../../../small-widgets/app_colors.dart';
import '../widgets/add_new_policy_screen.dart';
import '../widgets/policy_details_screen.dart';

class ManagePolicyScreen extends StatelessWidget {
  const ManagePolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: CommonAppbar(
          title: "Policies",
          actions: Padding(
            padding: EdgeInsets.only(right: screenWidth * 0.04),
            child: CircleAvatar(backgroundColor: Color(0XFF00778B),
              child: Image.asset(
                AppAssets.filterIcon,
                width: screenWidth * 0.2,
                height: screenHeight * 0.023,
              ),
            ),
          )),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04, vertical: screenHeight * 0.024),
        child: ListView.builder(
          itemCount: 3,
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            return Container(
              padding: EdgeInsets.all(screenWidth * 0.025),
              margin: EdgeInsets.only(bottom: screenHeight * 0.024),
              decoration: BoxDecoration(
                color: AppColors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 0),
                  ),
                ],
                borderRadius: BorderRadius.circular(12),
              ),
              child:
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      BahamasTextWidget(text: "Privacy & Policy", color: AppColors.blackBlue, fontSize: screenWidth * 0.04, fontWeight: FontWeight.w700),
                    ],
                  ),
                  SizedBox(height: screenHeight * 0.0097),
                  BahamasTextWidget(
                      text: "Lorem ipsum dolor sit amet consectetur. Scelerisque nibh tincidunt volutpat praesent...",
                      textAlign: TextAlign.start,
                      color: AppColors.grey,
                      fontSize: screenWidth * 0.026,
                      fontWeight: FontWeight.w500),
                  SizedBox(height: screenHeight * 0.0097),
                  Divider(color: AppColors.black.withOpacity(.1)),
                  SizedBox(height: screenHeight * 0.0097),
                  Row(
                    children: [
                      ManageDateAndText(date: '28 Feb, 2025 11:30 AM', text: 'Effective date'),
                      SizedBox(width: screenWidth * 0.025),
                      ManageDateAndText(date: '28 Feb, 2025 11:30 AM', text: 'Last update'),
                    ],
                  ),
                  SizedBox(height: screenHeight * 0.012),
                  BahamasTextWidget(text: "Attachment", color: AppColors.grey, fontSize: screenWidth * 0.026, fontWeight: FontWeight.w600),
                  SizedBox(height: screenHeight * 0.012),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.025, vertical: screenHeight * 0.0061),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(width: screenWidth * 0.0025, color: AppColors.greyEC)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(AppAssets.fileIcon, width: screenWidth * 0.1, height: screenHeight * 0.030),
                        SizedBox(width: screenWidth * 0.010),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            BahamasTextWidget(text: "image_png", color: AppColors.blackBlue, fontSize: screenWidth * 0.034, fontWeight: FontWeight.w500),
                            BahamasTextWidget(text: "1mb", color: AppColors.blackBlue, fontSize: screenWidth * 0.034, fontWeight: FontWeight.w500),
                          ],
                        ),
                        const Spacer(),
                        GestureDetector(
                            onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>PolicyDetailsScreen()));
                            },
                            child: Image.asset(AppAssets.eye, width: screenWidth * 0.06, height: screenHeight * 0.029)),
                        SizedBox(width: screenWidth * 0.035),
                        Image.asset(AppAssets.dawalod, width: screenWidth * 0.06, height: screenHeight * 0.029),
                      ],
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.012),
                  Row(
                    children: [
                      ClipRRect(
                          borderRadius: BorderRadius.circular(screenWidth * 0.0875),
                          child: Image.asset(AppAssets.user1, fit: BoxFit.cover, width: screenWidth * 0.0875, height: screenHeight * 0.042)),
                      SizedBox(width: screenWidth * 0.025),
                      BahamasTextWidget(text: "Sarah Thompson", color: AppColors.blackBlue, fontSize: screenWidth * 0.03, fontWeight: FontWeight.w600),
                      const Spacer(),
                      BahamasTextWidget(text: "(Transport Department)", color: AppColors.grey, fontSize: screenWidth * 0.026, fontWeight: FontWeight.w500),
                    ],
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class ManageDateAndText extends StatelessWidget {
  final String date;
  final String text;
  const ManageDateAndText({
    super.key,
    required this.date,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Expanded(
      flex: 1,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.025, vertical: screenHeight * 0.0061),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: AppColors.primaryLight,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(AppAssets.calendarProfileIcon, width: screenWidth * 0.035, height: screenHeight * 0.017),
            SizedBox(width: screenWidth * 0.012),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BahamasTextWidget(text: date, textAlign: TextAlign.start, color: AppColors.grey, fontSize: screenWidth * 0.026, fontWeight: FontWeight.w600),
                BahamasTextWidget(text: text, textAlign: TextAlign.start, color: AppColors.grey, fontSize: screenWidth * 0.026, fontWeight: FontWeight.w500),
              ],
            )
          ],
        ),
      ),
    );
  }
}

