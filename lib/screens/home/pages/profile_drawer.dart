import 'package:bahamas_constituent/screens/authentication/provider/sigin_provider.dart';
import 'package:bahamas_constituent/screens/my_profile/provider/profile_provider.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../change_password/change_password_screen.dart';
import '../../faqs/page/faq_screen.dart';
import '../../notification/providers/notification_provider.dart';
import '../../resourceCenter/pages/resource_centre.dart';

class ProfileDrawer extends StatefulWidget {
  const ProfileDrawer({super.key});

  @override
  State<ProfileDrawer> createState() => _ProfileDrawerState();
}

class _ProfileDrawerState extends State<ProfileDrawer> {
  final bool _notificationsEnabled = false;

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
                  Consumer<ProfileProvider>(
                    builder: (context, profileProvider, child) {
                      final profileData = profileProvider.profile;
                      return Column(
                        children: [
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
                                    child: CachedNetworkImage(imageUrl: profileData?.image ?? "",
                                      height: 100,
                                      width: 100,
                                      fit: BoxFit.cover,
placeholder: (context, url) => Container(
  height: 60,
  width: 60,
  color: Color(0xffEAF7FB),
  child: Icon(
    Icons.person,
    size: 40,
    color: AppColors.primary,
  ),
),
errorWidget: (context, url, error) {
  return Container(
    height: 60,
    width: 60,
    color: Color(0xffEAF7FB),
    child: Icon(
      Icons.person,
      size: 40,
      color: AppColors.primary,
    ),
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
                            text: profileData?.name ??"",
                            fontSize: 19,
                          ),
                          BahamasTextWidget(
                            text: profileData?.email ?? "Email Not Found",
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
                                      profileData?.citizenPoints.toString() ?? "N/a",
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
                        ],
                      );
                    },

                  ),
                  hSizedBox2,
                  profile(
                    title: "My Profile",
                    image: AppAssets.userProfileIcon,
                    onTap: () {
                      Navigator.pushNamed(context,AppRoutes.myProfile);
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
                  ),  profile(
                    title: "Access Bill Proposed",
                    image: AppAssets.issuesProfileIcon,
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.billProposedScreen,
                      );
                    },
                  ),
                  profile(
                    title: "Access Policy",
                    image: AppAssets.issuesProfileIcon,
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.policyListScreen,
                      );
                    },
                  ),
                  profile(
                    title: "Blocked Accounts",
                    image: AppAssets.lockIcon,
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.blockedUserScreen,
                      );
                    },
                  ),
                  profile(
                    title: "Polls & Surveys",
                    image: AppAssets.polls,
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.pollsAndSurveysScreen,
                      arguments: {
                        "initialIndex" : 0
                      }
                      );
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
                      showDialog(
                        context:
                        context,
                        builder:
                            (BuildContext
                        context) {
                          return AlertDialog(
                            contentPadding: EdgeInsets.symmetric(
                                vertical: 10.h,
                                horizontal: 10.w),
                            backgroundColor:
                            AppColors.white,
                            content:
                            SizedBox(
                              height:
                              250.h,
                              child:
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      SizedBox(height: 30.h, width: 30.w),
                                      Image.asset(AppAssets.lockIcon, height: 100.w, width: 100.w),
                                      InkWell(
                                          onTap: () {
                                            Navigator.of(context).pop();
                                          },
                                          child: Image.asset(AppAssets.iconClear, height: 35.w, width: 35.w, fit: BoxFit.fill)),
                                    ],
                                  ),
                                  SizedBox(height: 10.h),
                                  BahamasTextWidget(
                                    text: "Are you sure?",
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.blackBlue,
                                  ),
                                  BahamasTextWidget(
                                    text: "Are you sure you want to Logout",
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.grey,
                                  ),
                                  SizedBox(height: 15.h),
                                  Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 45.w),
                                    child: BahamasButton(
                                      height: 40.h,
                                      textStyle: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w700, color: AppColors.white),
                                      radius: BorderRadius.circular(50.r),
                                      onTap: () {
                                        // final loginProvider = Provider.of<LoginProvider>(context, listen: false);
                                        // loginProvider.clearRememberCred();
                                        sp?.putString(LocalConfig.token, "SignIn");
                                        sp?.putBool(LocalConfig.isRememberMeChecked, false);
                                        Navigator.of(context).pop();
                                        Navigator.pushNamedAndRemoveUntil(context,AppRoutes.signin,(route) => false);
                                        // log("confirm Delete thread");
                                      },
                                      buttonText: 'Yes, Confirm',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                      // sp?.putString(LocalConfig.token, "SignIn");
                      // Navigator.pushNamed(context, AppRoutes.signin);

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
    final notiValue = sp?.getBool(LocalConfig.notiOnOff);

    return InkWell(
      onTap:onTap,
      child: Container(
        height: 50.sp,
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
              SizedBox(
                height: 40.h,
                width: 40.w,
                child: FittedBox(
                    fit: BoxFit.fill,
                    child: Consumer<NotificationProvider>(
                      builder: (BuildContext context, notificationProvider, Widget? child) {
                        return Switch(
                            activeTrackColor: AppColors.primary,
                            overlayColor: WidgetStateProperty.all(AppColors.primary),
                            inactiveTrackColor: AppColors.primary.withOpacity(.2),
                            trackOutlineColor: WidgetStateProperty.all(AppColors.primary),
                            inactiveThumbColor: AppColors.primary,
                            value: notiValue ?? true,

                            onChanged: (value) {
                              notificationProvider.turnOnOff();
                              notificationProvider.updateNotification(value);
                            });
                      },
                    )),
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