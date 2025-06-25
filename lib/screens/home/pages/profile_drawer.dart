import 'package:bahamas_constituent/screens/my_profile/pages/edit_profile.dart';
import 'package:flutter/material.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../components/sizes_box.dart';
import '../../../small-widgets/app_assets.dart';
import '../../../small-widgets/app_colors.dart';
import '../../../utils/routes/routes.dart';
import '../../change_password/change_password_screen.dart';
import '../../faq,s/page/faq_screen.dart';
import '../../polls_and_surveys/pages/polls_and_surveys.dart';
import '../../resourceCenter/pages/resource_centre.dart';

class ProfileDrawer extends StatefulWidget {
  const ProfileDrawer({super.key});

  @override
  State<ProfileDrawer> createState() => _ProfileDrawerState();
}

class _ProfileDrawerState extends State<ProfileDrawer> {
  bool _notificationsEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
            color: AppColors.white,
          ),
          margin: EdgeInsets.only(right: 30),
          padding: EdgeInsets.all(15),
          alignment: Alignment.centerLeft,
          height: MediaQuery.of(context).size.height,
          child: ListView(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  hSizedBox4,
                  SizedBox(
                    height: 103,
                    width: 103,
                    child: Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: AppColors.primary.withOpacity(0.3),
                                width: 2),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Image.network(
                              "Mobile Application for Constituent",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Image.asset(
                                  AppAssets.user1,
                                  height: 100,
                                  width: 100,
                                  fit: BoxFit.cover,
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  hSizedBox1,
                  BahamasTextWidget(
                    text: "Esther Howard",
                    fontSize: 19,
                  ),
                  BahamasTextWidget(
                    text: "esther.howard@gmail.com",
                    fontSize: 14, 
                    fontWeight: FontWeight.w500,
                    color: AppColors.grey,
                  ),
                  BahamasTextWidget(
                    text: "Citizen points",
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.grey,
                  ),
                  SizedBox(height: 8,),
                  Center(
                    child: Container(
                      height: MediaQuery.of(context).size.height * 0.048,
                      width: MediaQuery.of(context).size.width * 0.25 ,
                      decoration: BoxDecoration(
                        color: Colors.deepOrange.shade50,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Color(0XFFE07819))
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              '1,500',
                              style: TextStyle(
                                color: AppColors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 2),
                            Image.asset(
                              AppAssets.points,
                              height: 24,
                              width: 24,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(Icons.star, color: AppColors.white, size: 24);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  hSizedBox2,
                  profile(
                    title: "My Profile",
                    image: AppAssets.userProfileIcon,
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> EditProfile()));
                    },
                  ),
                  profile(
                    title: "Access Forums",
                    image: AppAssets.accessFourmsProfileIcon,
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.accessForums,
                      );
                    },
                  ),
                  profile(
                    title: "Event",
                    image: AppAssets.calendarProfileIcon,
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.eventCalender,
                      );
                    },
                  ),
                  profile(
                    title: "Access Issues Reported",
                    image: AppAssets.issuesProfileIcon,
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.issuesReported,
                      );
                    },
                  ),
                  profile(
                    title: "Polls & Surveys",
                    image: AppAssets.pollProfileIcon,
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => PollsAndSurveys()));
                    },
                  ),
                  profile(
                    title: "Resource Center",
                    image: AppAssets.pollProfileIcon,
                    onTap: () {
                      Navigator.push(context,MaterialPageRoute(builder: (context)=> ResourceCentre()));
                    },
                  ),
                  profile(
                    title: "Faq's",
                    image: AppAssets.policyProfileIcon,
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => FaqsScreen()));
                    },
                  ),
                  profile(
                    title: "Notifications",
                    image: AppAssets.notificationIcon,
                    onTap: () {
                    },
                  ),
                  profile(
                    title: "Change Password",
                    image: AppAssets.lockIcon,
                    onTap: () {
                       Navigator.push(context, MaterialPageRoute(builder: (context) => ChangePasswordScreen()));
                    },
                  ),
                  profile(
                    title: "Logout",
                    image: AppAssets.logoutIcon,
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.signin);

                    },
                  ),
                ],
              ),
            ],
          ),
        )
      ],
    );
  }
  Widget profile({
    required String title,
    required String image,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap:onTap,
      child: Container(
        height: 50,
        margin: EdgeInsets.symmetric(horizontal: 2, vertical: 6),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 4)],
        ),
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Image.asset(
                    image,
                    height: 24,
                    color: AppColors.primary,
                  ),
                  wSizedBox1,
                  BahamasTextWidget(
                    text: title,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
            ),
            if (title == "Notifications")
              Switch(
                value: _notificationsEnabled,
                onChanged: (bool value) {
                  setState(() {
                    _notificationsEnabled = value;
                  });
                },
                activeColor: Colors.white,
                activeTrackColor: Color(0XFF00778B),
              )
            else
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 20,
                color: AppColors.black,
              ),
          ],
        ),
      ),
    );
  }
}