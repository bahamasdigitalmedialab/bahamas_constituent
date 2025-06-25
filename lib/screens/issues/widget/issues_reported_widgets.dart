
import 'package:bahamas_constituent/small-widgets/app_date_time_formatter.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';
import 'package:flutter/material.dart';

import '../../../components/bahamas_text_widget.dart';
import '../../../components/sizes_box.dart';
import '../../../small-widgets/app_colors.dart';
import '../pages/issue_detailed.dart';

class IssuesReportedWidget extends StatelessWidget {
  final String? status;
  final String? reportedBy;
  final String? issueId;
  final String? id;
  final String? dateTime;
  final VoidCallback? onTap;
  const IssuesReportedWidget(
      {super.key,
      this.status,
      this.reportedBy,
      this.issueId,
      this.id,
      this.dateTime,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ??
          () {
    Navigator.pushNamed(context, AppRoutes.issueDetailed, arguments: {
      "issueId" : id
    });

          },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 10),
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
          boxShadow: [BoxShadow(blurRadius: 4, color: AppColors.shadow)],
        ),
        child: Row(
          children: [
            wSizedBox1,
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                  color: AppColors.secondaryLight,
                  borderRadius: BorderRadius.circular(23)),
              child: Center(
                child: Icon(
                  Icons.error,
                  size: 30,
                  color: AppColors.secondary,
                ),
              ),
            ),
            wSizedBox2,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Expanded(
                        child: BahamasTextWidget(
                          textAlign: TextAlign.left,
                          text: "Issue ID# : $issueId",
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(vertical: 2, horizontal: 10),
                        decoration: BoxDecoration(
                          color: status == "Resolved"
                              ? AppColors.green
                              : status == "In Progress"
                                  ? AppColors.yellow
                                  : Color(0xFFFF9533),
                          borderRadius: BorderRadius.circular(28),
                        ),
                        child: BahamasTextWidget(
                          text: status ?? "N/a",
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: status == "Resolved"
                              ? AppColors.white
                              : AppColors.black,
                        ),
                      )
                    ],
                  ),
                  // hSizedBox,
                  BahamasTextWidget(
                    text: reportedBy ?? "N/a",
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                  // hSizedBox,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.calendar_month_outlined,
                        color: AppColors.grey,
                        size: 12,
                      ),
                      wSizedBox,
                      BahamasTextWidget(
                        text: changeDateFormatDHA(dateTime),
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: AppColors.grey,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    ;
  }
}
