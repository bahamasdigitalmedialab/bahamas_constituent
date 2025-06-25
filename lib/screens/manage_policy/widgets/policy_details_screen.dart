
import 'package:flutter/material.dart';

import '../../../components/Common_appbar.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../small-widgets/app_assets.dart';
import '../../../small-widgets/app_colors.dart';

class PolicyDetailsScreen extends StatefulWidget {
  const PolicyDetailsScreen({super.key});

  @override
  State<PolicyDetailsScreen> createState() => _PolicyDetailsScreenState();
}

class _PolicyDetailsScreenState extends State<PolicyDetailsScreen> {
  List categoryList = ["News", "Article", "Policy", "Privacy"];
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: CommonAppbar(title: 'Policy details'),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04, vertical: screenHeight * 0.024),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BahamasTextWidget(text: "Privacy & Policy", color: AppColors.blackBlue, fontSize: screenWidth * 0.04, fontWeight: FontWeight.w700),
                ],
              ),
              SizedBox(height: screenHeight * 0.018),
              Container(
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.037, vertical: screenHeight * 0.024),
                decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(screenWidth * 0.025)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                    ),
                    SizedBox(height: screenHeight * 0.024),
                    BahamasTextWidget(text: "Policy Description", color: AppColors.blackBlue, fontSize: screenWidth * 0.035, fontWeight: FontWeight.w600),
                    BahamasTextWidget(
                        text:
                        "Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus",
                        color: AppColors.grey,
                        textAlign: TextAlign.justify,
                        fontSize: screenWidth * 0.03,
                        fontWeight: FontWeight.w400),
                    SizedBox(height: screenHeight * 0.024),
                    BahamasTextWidget(text: "Policy Content", color: AppColors.blackBlue, fontSize: screenWidth * 0.035, fontWeight: FontWeight.w600),
                    BahamasTextWidget(
                        text:
                        "Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus"
                            " Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus",
                        color: AppColors.grey,
                        textAlign: TextAlign.justify,
                        fontSize: screenWidth * 0.03,
                        fontWeight: FontWeight.w400),
                    SizedBox(height: screenHeight * 0.024),
                    BahamasTextWidget(text: "Category Tags", color: AppColors.blackBlue, fontSize: screenWidth * 0.035, fontWeight: FontWeight.w600),
                    SizedBox(height: screenHeight * 0.012),
                    SizedBox(
                      height: screenHeight * 0.032,
                      child: ListView.builder(
                        itemCount: categoryList.length,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          var categoryData = categoryList[index];
                          return Container(
                            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.053),
                            margin: EdgeInsets.only(right: screenWidth * 0.025),
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(screenWidth * 0.07), color: AppColors.white),
                            child: Center(
                              child: BahamasTextWidget(text: categoryData, color: AppColors.blackBlue, fontSize: screenWidth * 0.035, fontWeight: FontWeight.w600),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.024),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BahamasTextWidget(text: "Effective Date", color: AppColors.blackBlue, fontSize: screenWidth * 0.035, fontWeight: FontWeight.w600),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(AppAssets.calendar2, width: screenWidth * 0.035, height: screenHeight * 0.017),
                            SizedBox(width: screenWidth * 0.012),
                            BahamasTextWidget(
                                text: "28 Feb, 2025 11:30 AM", textAlign: TextAlign.start, color: AppColors.grey, fontSize: screenWidth * 0.026, fontWeight: FontWeight.w500)
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: screenHeight * 0.012),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BahamasTextWidget(text: "Last Update", color: AppColors.blackBlue, fontSize: screenWidth * 0.035, fontWeight: FontWeight.w600),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(AppAssets.calendar2, width: screenWidth * 0.035, height: screenHeight * 0.017),
                            SizedBox(width: screenWidth * 0.012),
                            BahamasTextWidget(
                                text: "28 Feb, 2025 11:30 AM", textAlign: TextAlign.start, color: AppColors.grey, fontSize: screenWidth * 0.026, fontWeight: FontWeight.w500)
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

