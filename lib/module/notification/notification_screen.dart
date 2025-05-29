import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import '../../components/Common_appbar.dart';
import '../../components/bahamas_text_widget.dart';
import '../../small-widgets/app_assets.dart';
import '../../small-widgets/app_colors.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List daysList = ["Today", "Yesterday", "Monday"];
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: CommonAppbar(
        title: 'Notification',
        actions: PopupMenuButton(
          color: AppColors.white,
          offset: const Offset(0, 40),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          onSelected: (value) {
            if (value == 0) {
            } else if (value == 1) {
            } else if (value == 2) {
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(
              height: screenHeight * 0.059,
              value: 0,
              child: Column(
                children: [
                  Row(
                    children: [
                      Image.asset(AppAssets.readAll, height: screenWidth * 0.075, width: screenWidth * 0.075),
                      SizedBox(width: screenWidth * 0.02),
                      BahamasTextWidget(
                        text: "Read All",
                        fontSize: screenWidth * 0.037,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blackBlue,
                      )
                    ],
                  ),
                  SizedBox(height: screenHeight * 0.012),
                  Container(
                    height: screenHeight * 0.0012,
                    width: double.infinity,
                    color: AppColors.blackBlue,
                  )
                ],
              ),
            ),
            PopupMenuItem(
              height: screenHeight * 0.059,
              value: 1,
              child: Column(
                children: [
                  Row(
                    children: [
                      Image.asset(AppAssets.unreadAll, height: screenWidth * 0.075, width: screenWidth * 0.075),
                      SizedBox(width: screenWidth * 0.02),
                      BahamasTextWidget(
                        text: "Unread All",
                        fontSize: screenWidth * 0.037,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blackBlue,
                      )
                    ],
                  ),
                  SizedBox(height: screenHeight * 0.012),
                  Container(
                    height: screenHeight * 0.0012,
                    width: double.infinity,
                    color: AppColors.blackBlue,
                  )
                ],
              ),
            ),
            PopupMenuItem(
              height: screenHeight * 0.049,
              value: 2,
              child: Row(
                children: [
                  Image.asset(AppAssets.deleteAll, height: screenWidth * 0.075, width: screenWidth * 0.075),
                  SizedBox(width: screenWidth * 0.02),
                  BahamasTextWidget(
                    text: "Delete",
                    fontSize: screenWidth * 0.037,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackBlue,
                  )
                ],
              ),
            ),
          ],
          child: Padding(
            padding: EdgeInsets.only(right: screenWidth * 0.04),
            child: Image.asset(AppAssets.groupChats, height: screenWidth * 0.075, width: screenWidth * 0.075),
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: daysList.length,
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.037, vertical: screenHeight * 0.012),
        itemBuilder: (context, index) {
          var daysName = daysList[index];
          return Padding(
            padding: EdgeInsets.only(bottom: screenHeight * 0.024),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BahamasTextWidget(
                  text: daysName,
                  fontSize: screenWidth * 0.037,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
                ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: 4,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index2) {
                    return Slidable(
                      endActionPane: ActionPane(extentRatio: .25, motion: const ScrollMotion(), children: [
                        Container(
                          width: screenWidth * 0.23,
                          color: AppColors.red,
                          child: Center(
                            child: Image.asset(AppAssets.deleteSli, width: screenWidth * 0.0740, height: screenHeight * 0.040),
                          ),
                        )
                      ]),
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Image.asset(AppAssets.logoWh, height: screenWidth * 0.1, width: screenWidth * 0.1),
                        title: BahamasTextWidget(
                          text: "Lorem ipsum dolor sit amet ",
                          fontSize: screenWidth * 0.04,
                          textAlign: TextAlign.start,
                          fontWeight: FontWeight.w600,
                          color: AppColors.blackBlue,
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            BahamasTextWidget(
                              text: "Eget tortor ultricies turpis at pellentesque fam",
                              fontSize: screenWidth * 0.0275,
                              textAlign: TextAlign.start,
                              fontWeight: FontWeight.w400,
                              color: AppColors.blackBlue,
                            ),
                            SizedBox(height: screenHeight * 0.0061),
                            Align(
                              alignment: Alignment.centerRight,
                              child: BahamasTextWidget(
                                text: "12:20  10/05/2024",
                                fontSize: screenWidth * 0.0275,
                                fontWeight: FontWeight.w400,
                                color: AppColors.blackBlue,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

