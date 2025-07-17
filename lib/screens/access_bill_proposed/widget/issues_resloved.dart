import 'package:flutter/material.dart';
import '../../../components/Common_appbar.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../components/sizes_box.dart';
import '../../../small-widgets/app_assets.dart';
import '../../../small-widgets/app_colors.dart';

class IssuesResolved extends StatefulWidget {
  const IssuesResolved({super.key});

  @override
  State<IssuesResolved> createState() => _IssueDetailedScreenState();
}

class _IssueDetailedScreenState extends State<IssuesResolved> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Bill Proposal Detail"),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: [
                hSizedBox1,
                Container(
                  width: 326,
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(blurRadius: 4, color: AppColors.shadow)
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          BahamasTextWidget(
                            text: "Issue ID",
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                          BahamasTextWidget(
                            text: "#BK0002212",
                            fontWeight: FontWeight.w500,
                            color: AppColors.grey,
                            fontSize: 13,
                          ),
                        ],
                      ),
                      hSizedBox,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          BahamasTextWidget(
                            text: "Reported On",
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                          BahamasTextWidget(
                            text: "28 Feb, 2025 11:30 AM",
                            fontWeight: FontWeight.w500,
                            color: AppColors.grey,
                            fontSize: 13,
                          ),
                        ],
                      ),
                      hSizedBox,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          BahamasTextWidget(
                            text: "Current Stage",
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                          Container(
                            width: 100,
                            height: 25,
                            padding: EdgeInsets.symmetric(
                                vertical: 2, horizontal: 10),
                            decoration: BoxDecoration(
                              color: Color(0XFF2C8B00),
                              borderRadius: BorderRadius.circular(28),
                            ),
                            child: BahamasTextWidget(
                              text: "Resolved",
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.white,
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
                hSizedBox2,
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child:
                  Stack(
                    children: [
                      Positioned(
                        top: 5,
                        left: 7,
                        child: Column(
                          children: List.generate(16, (value) {
                            return BahamasTextWidget(
                              text: "|",
                              fontSize: 5,
                              fontWeight: FontWeight.w900,
                            );
                          }),
                        ),
                      ),
                      Column(
                        children: [
                          DotsProgress(
                              title: "Received",
                              time: "28 Feb, 2025 11:30 AM",
                              status: "2 days",
                              dotColor: AppColors.primary),
                          DotsProgress(
                              title: "In Progress",
                              time: "28 Feb, 2025 11:30 AM",
                              status: "Ongoing",
                              statusColor: AppColors.greenLight,
                            dotColor: AppColors.primary
                          ),
                          DotsProgress(
                              title: "Resolved",
                              time: "28 Feb, 2025 11:30 AM",
                              status: "Pending",
                              height: 30,
                              dotColor: AppColors.primary
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                hSizedBox2,
                Container(
                  width: w,
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(blurRadius: 4, color: AppColors.shadow)
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Image.asset(
                              AppAssets.men4,
                              height: 30,
                              width: 30,
                              fit: BoxFit.cover,
                            ),
                          ),
                          wSizedBox1,
                          BahamasTextWidget(
                            text: "Guy Hawkins",
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          )
                        ],
                      ),
                      hSizedBox1,
                      BahamasTextWidget(
                        text: "Upload Images",
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                      hSizedBox,
                      ImageWidget(),
                      ImageWidget(),
                      hSizedBox,
                      BahamasTextWidget(
                        text: "Location",
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                      hSizedBox1,
                      BahamasTextWidget(
                        textAlign: TextAlign.left,
                        text: "2972 Westheimer Rd. Santa Ana, Illinois 85486 ",
                        fontSize: 13,
                        color: AppColors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                      hSizedBox1,
                      BahamasTextWidget(
                        text: "Description",
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                      hSizedBox1,
                      BahamasTextWidget(
                        textAlign: TextAlign.left,
                        text:
                        "Lorem ipsum dolor sit amet consectetur. Pharetra amet leo nibh amet libero. Sed odio orci tellus suspendisse nisi. Turpis ultrices ac dictum adipiscing risus. Tincidunt nunc adipiscing etiam",
                        fontSize: 13,
                        color: AppColors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                      hSizedBox1,
                      BahamasTextWidget(
                        text: "Resolutions",
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                      hSizedBox1,
                      BahamasTextWidget(
                        textAlign: TextAlign.left,
                        text:
                        "Lorem ipsum dolor sit amet consectetur. Pharetra amet leo nibh amet libero. Sed odio orci tellus suspendisse nisi. Turpis ultrices ac dictum adipiscing risus. Tincidunt nunc adipiscing etiam",
                        fontSize: 13,
                        color: AppColors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget DotsProgress({
    required String title,
    required String time,
    required String status,
    final double? height,
    Color? statusColor,
    Color? dotColor,
  }) {
    return SizedBox(
      height: height ?? 50,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                Icons.circle,
                size: 15,
                color: dotColor ?? AppColors.greyLight,
              ),
              wSizedBox1,
              BahamasTextWidget(
                text: title,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ],
          ),
          Row(
            children: [
              BahamasTextWidget(
                text: time,
                fontWeight: FontWeight.w500,
                color: AppColors.grey,
                letterSpacing: -0.2,
                fontSize: 10,
              ),
              wSizedBox1,
              Container(
                padding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
                decoration: BoxDecoration(
                  color: statusColor ?? AppColors.greyLight,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: BahamasTextWidget(
                  text: status,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: AppColors.black,
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget ImageWidget() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: AppColors.greyEC, width: 2),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 40,
            width: 40,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              shape: BoxShape.circle,
            ),
            child: Image.asset(AppAssets.fileIcon),
          ),

          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BahamasTextWidget(
                  text: "image_png",
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
                BahamasTextWidget(
                  text: "1mb",
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                padding: EdgeInsets.zero,
                constraints: BoxConstraints(),
                onPressed: () {},
                icon: Icon(Icons.visibility, color: AppColors.blackBlue),
              ),
              IconButton(
                padding: EdgeInsets.zero,
                constraints: BoxConstraints(),
                onPressed: () {},
                icon: Icon(Icons.file_download_outlined,
                    color: AppColors.blackBlue),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
