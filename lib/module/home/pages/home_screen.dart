
import 'package:bahamas_constituent/module/home/pages/profile_drawer.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../components/bahamas_text_widget.dart';
import '../../../components/sizes_box.dart';
import '../../../small-widgets/app_assets.dart';
import '../../../small-widgets/app_colors.dart';
import '../../manage_policy/pages/manage_policy_screen.dart';
import '../../notification/notification_screen.dart';
import '../provider/dashboard_provider.dart';
import '../widgets/horizontal_date_picker.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _key = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery
        .of(context)
        .size
        .width;
    final screenHeight = MediaQuery
        .of(context)
        .size
        .height;

    return Scaffold(
      key: _key,
      drawer: ProfileDrawer(),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100),
        child: Container(
          height: 100,
          padding: const EdgeInsets.only(top: 30, left: 15, right: 15),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.4),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: Image.network(
                "",
                height: 50,
                width: 50,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(
                    AppAssets.men4,
                    height: 50,
                    width: 50,
                    fit: BoxFit.cover,
                  );
                },
              ),
            ),
            title: const Text(
              "Esther Howard",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  size: 15,
                ),
                const SizedBox(width: 3),
                Text(
                  "Bank location",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    // fontFamily: GoogleFonts.montserrat().fontFamily
                  ),
                ),
              ],
            ),
            trailing: SizedBox(
              width: 100,
              height: 18,
              child: Stack(
                children: [
                  Row(
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          IconButton(
                            padding: EdgeInsets.zero,
                            onPressed: () {
                              Navigator.push(context,MaterialPageRoute(builder: (context) => NotificationScreen()));
                            },
                            icon: Image.asset(
                              AppAssets.bellIcon,
                            ),
                          ),
                          // Notification badge
                          Positioned(
                            right: 15,
                            top: 0,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        padding: EdgeInsets.zero,
                        onPressed: () {
                          _key.currentState?.openDrawer();
                        },
                        icon: Image.asset(
                          AppAssets.menuIcon,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: Consumer<DashboardProvider>(
          builder: (context, homeProvider, child) {
            return ListView(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 20, horizontal: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HorizontalDatePicker(),
                      SizedBox(height: 12,),
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Today',
                            style: TextStyle(fontFamily: GoogleFonts
                              .cairo()
                              .fontFamily,
                              color: Color(0XFF0D0221),
                              fontSize: 16,
                              fontWeight: FontWeight.bold),),
                          Text('View All', style: TextStyle(color: Color(
                              0XFF00778B), fontSize: 16),),
                        ],
                      ),
                      hSizedBox1,
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(color: AppColors.shadow, blurRadius: 4)
                          ],
                        ),
                        child: Column(
                          children: homeProvider.events.map((event) {
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  hSizedBox,
                                  SizedBox(
                                    width: 50,
                                    child: Text(
                                      '${event.slot.hour.toString().padLeft(
                                          2,'0')}:${event.slot.minute
                                          .toString().padLeft(2, '0')}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      height: 70,
                                      padding: const EdgeInsets.all(12),
                                      margin: const EdgeInsets.only(left: 8),
                                      decoration: BoxDecoration(
                                        color: Color(0xFFFFF1E8),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  event.title,
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black87,
                                                  ),
                                                ),
                                                const SizedBox(height: 1),
                                                Text(
                                                  'Time ${event.timeLabel}',
                                                  style: TextStyle(
                                                    fontSize: 13,
                                                    color: Colors.black54,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Container(
                                            width: 16,
                                            height: 16,
                                            decoration: BoxDecoration(
                                              color: Colors.red.shade100,
                                              shape: BoxShape.circle,
                                            ),
                                            child: Center(
                                              child: Container(
                                                width: 8,
                                                height: 8,
                                                decoration: BoxDecoration(
                                                  color: Colors.red,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                      hSizedBox2,
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Surveys and Polls',
                            style:
                            TextStyle(fontFamily: GoogleFonts
                                .cairo()
                                .fontFamily,
                                color: Color(0XFF0D0221),
                                fontSize: 16,
                                fontWeight: FontWeight.bold),),
                          Text('View All', style: TextStyle(color: Color(
                              0XFF00778B), fontSize: 16),),
                        ],
                      ),
                      hSizedBox1,
                      Row(
                        children: [
                          Expanded(
                            child: ForumsNotifications(
                                title: "Total Polls",
                                numbers: "10",
                                image: AppAssets.massage),
                          ),
                          const SizedBox(
                            width: 15,
                          ),
                          Expanded(
                            child: ForumsNotifications(
                              title: "Total Surveys",
                              numbers: "20",
                              image: AppAssets.polls,
                            ),
                          ),
                        ],
                      ),
                      hSizedBox2,
                      Text('Forums & Notification',
                        style:
                        TextStyle(fontFamily: GoogleFonts
                            .cairo()
                            .fontFamily,
                            color: Color(0XFF0D0221),
                            fontSize: 16,
                            fontWeight: FontWeight.bold),),
                      hSizedBox1,
                      Row(
                        children: [
                          Expanded(
                            child: ForumsNotifications(
                                title: "Active Forums",
                                numbers: "10",
                                image: AppAssets.activeForumsIcon),
                          ),
                          const SizedBox(
                            width: 15,
                          ),
                          Expanded(
                            child: ForumsNotifications(
                              title: "Unread Messages",
                              numbers: "20",
                              image: AppAssets.sendMassage2,
                             // showNotificationDot: true,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12,),
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Policies', style: TextStyle(fontFamily: GoogleFonts
                              .cairo()
                              .fontFamily,
                              color: Color(0XFF0D0221),
                              fontSize: 16,
                              fontWeight: FontWeight.bold),),
                          Text('View All', style: TextStyle(color: Color(
                              0XFF00778B), fontSize: 16),),
                        ],
                      ),
                      hSizedBox1,
                      GestureDetector(
                        onTap: (){
                          Navigator.push(context,MaterialPageRoute(builder: (context)=> ManagePolicyScreen()));
                        },
                        child: Container(height: 162,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                            boxShadow: [BoxShadow(blurRadius: 4, color: Colors
                                .grey.withOpacity(0.2))
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.vertical,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  BahamasTextWidget(text: "Privacy & Policy",
                                      color: AppColors.blackBlue,
                                      fontSize: screenWidth * 0.05,
                                      fontWeight: FontWeight.w700),
                                  SizedBox(height: screenHeight * 0.0097),
                                  BahamasTextWidget(
                                      text: "Lorem ipsum dolor sit amet consectetur. Scelerisque nibh tincidunt volutpat praesent...",
                                      textAlign: TextAlign.start,
                                      color: AppColors.grey,
                                      fontSize: screenWidth * 0.032,
                                      fontWeight: FontWeight.w500),
                                  SizedBox(height: screenHeight * 0.0097),
                                  Divider(color: AppColors.black.withOpacity(.1)),
                                  SizedBox(height: screenHeight * 0.0097),
                                  Row(
                                    children: [
                                      ManageDateAndText(
                                          date: '28 Feb, 2025 11:30 AM',
                                          text: 'Effective date'),
                                      SizedBox(width: screenWidth * 0.025),
                                      ManageDateAndText(
                                          date: '28 Feb, 2025 11:30 AM',
                                          text: 'Last update'),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      hSizedBox2,
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Issue Reported', style: TextStyle(fontFamily: GoogleFonts
                              .cairo()
                              .fontFamily,
                              color: Color(0XFF0D0221),
                              fontSize: 16,
                              fontWeight: FontWeight.bold),),
                          Text('View All', style: TextStyle(color: Color(
                              0XFF00778B), fontSize: 16),),
                        ],
                      ),
                      hSizedBox1,
                      reportedIssues(statusText: 'Received'),
                      hSizedBox2,
                      reportedIssues(
                        statusText: 'Resolved',
                      )
                    ],
                  ),
                )
              ],
            );
          }),
    );
  }

  Widget ForumsNotifications({
    required String title,
    required String numbers,
    required String image,
    bool showNotificationDot = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        boxShadow: [
          BoxShadow(blurRadius: 4, color: Colors.grey.withOpacity(0.2))
        ],
      ),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 60,
                width: 60,
                padding: const EdgeInsets.all(15),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFE0F7FA),
                ),
                child: Image.asset(image),
              ),
              if (showNotificationDot)
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text(
                        "1",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: GoogleFonts.nunitoSans(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF0D0221),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            numbers,
            style: GoogleFonts.nunitoSans(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: const Color(0xFF00778B),
            ),
          ),
        ],
      ),
    );
  }


  Widget reportedIssues({String statusText = "Received"}) {
    Color backgroundColor;
    if (statusText == "Resolved") {
      backgroundColor = Color(0XFF7ED954);
    } else {
      backgroundColor = Color(0XFFFFC72C);
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        boxShadow: [BoxShadow(blurRadius: 4, color: AppColors.shadow)],
      ),
      child: Row(
        children: [
          wSizedBox1,
          Icon(
            Icons.error,
            size: 30,
            color: AppColors.secondary,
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
                        text: "Issue ID# : BK0002212",
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                          vertical: 2, horizontal: 10),
                      decoration: BoxDecoration(
                        color: backgroundColor,
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: BahamasTextWidget(
                        text: statusText,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    )
                  ],
                ),
                hSizedBox,
                BahamasTextWidget(
                  text: "Constituent Name",
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
                hSizedBox,
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                  Image.asset(AppAssets.calendar2),
                    wSizedBox,
                    BahamasTextWidget(
                      text: "28 Feb, 2025 11:30 AM",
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
            Image.asset(AppAssets.calendar2, width: screenWidth * 0.035, height: screenHeight * 0.017),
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
