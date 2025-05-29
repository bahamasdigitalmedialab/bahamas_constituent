import 'package:flutter/material.dart';

import '../../../components/Common_appbar.dart';
import '../../../components/bahamas_text_field.dart';
import '../../../components/sizes_box.dart';
import '../../../small-widgets/app_assets.dart';
import '../../../small-widgets/app_colors.dart';
import '../widget/issueReported_resloved.dart';
import '../widget/issues_reported_widgets.dart';
import '../widget/report_new_issues.dart';

class IssuesReportedScreen extends StatefulWidget {
  const IssuesReportedScreen({super.key});

  @override
  State<IssuesReportedScreen> createState() => _IssuesReportedScreenState();
}

class _IssuesReportedScreenState extends State<IssuesReportedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Manage Issues"),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: BahamasTextFormField(
                        prefixIcon: Icon(Icons.search),
                        hintText: "Search name, email, or role",
                      ),
                    ),
                    wSizedBox1,
                    InkWell(
                      onTap: () {
                        // Handle filter tap
                      },
                      child: Container(
                        height: 48,
                        width: 48,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        padding: EdgeInsets.all(15),
                        child: Image.asset(AppAssets.filterIcon),
                      ),
                    ),
                  ],
                ),
                hSizedBox1,
                IssuereportedResloved(status: "Resolved"),
                IssuesReportedScreenWidget(status: "In Progress"),
                IssuereportedResloved(status: "Resolved"),
                IssuesReportedScreenWidget(status: "In Progress"),
                IssuereportedResloved(status: "Received"),
                IssuesReportedScreenWidget(status: "In Progress"),
                IssuereportedResloved(status: "Resolved"),
              ],
            ),
          )
        ],
      ),
      // Add the FloatingActionButton here
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => ReportNewIssues()));
        },
        backgroundColor: Color(0XFFE87B35),
        child: const Icon(Icons.add, color: Colors.white),
        shape: CircleBorder(),
      ),
    );
  }
}