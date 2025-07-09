
import 'dart:developer';

import 'package:bahamas_constituent/utils/app_imports.dart';
import 'package:geocoding/geocoding.dart';
import 'package:location/location.dart' as currentLocation;

import '../../authentication/biometric/biometric_config.dart';
import '../../authentication/biometric/biometric_helper.dart';
import '../../massage/pages/massage_screen.dart';
import '../../mp_team/pages/mp_team_screen.dart';
import '../../my_profile/provider/my_profile_provider.dart';
import '../../my_profile/provider/profile_provider.dart';
import '../../notification/providers/notification_provider.dart';
import '../provider/dashboard_provider.dart';
import 'home_screen.dart';

class  DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> with WidgetsBindingObserver{

  @override
  void initState() {
    // Future.wait([
    // authenticate()
    // ]);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final profileProvider = Provider.of<ProfileProvider>(context, listen: false);
      profileProvider.fetchProfile();
      final provider = Provider.of<NotificationProvider>(context, listen: false);
      provider.fetchNotifications();
    });
    super.initState();
    WidgetsBinding.instance.addObserver(this);

  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      final provider = Provider.of<MyProfileProvider>(context, listen: false);
      log("App Resumed from background");
      provider.authBioCheck();
      // context.read<MyProfileProvider>().validateJWT();
    }
  }
  String userLocation = "";
  @override
  Widget build(BuildContext context) {
    final List<Widget> widgetOptions = <Widget>[
       HomeScreen(location: userLocation,),
       MPTeamScreen(),
       MessageScreen()
    ];
    return Consumer<DashboardProvider>(builder: (context, provider, child) {
      return Scaffold(
        extendBody: true,
         bottomNavigationBar: Container(
           height: 80.h,
           margin: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
           decoration: BoxDecoration(
            border: Border(
              top: BorderSide(width: 1, color: AppColors.grey.withOpacity(0.3)),
            ),
            color: AppColors.white,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(3, (index) {
              final icons = [
                AppAssets.homeIcon,
                AppAssets.teamIcon,
                AppAssets.messageIcon,
              ];
              final labels = ['Home', 'MP Team', 'Messages'];
              final isSelected = provider.selectedIndex == index;
              return GestureDetector(
                onTap: () => provider.onItemTapped(index),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ImageIcon(
                      AssetImage(icons[index]),
                      size: 30,
                      color: isSelected ? AppColors.primary : AppColors.grey,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      labels[index],
                      style: GoogleFonts.montserrat(
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                        color: isSelected ? AppColors.primary : AppColors.grey,
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (isSelected)
                      Container(
                        width: 80,
                        height: 5,
                        color: Color(0XFF00778B),
                      ),
                  ],
                ),
              );
            }),
          ),
        ),
        body: widgetOptions[provider.selectedIndex],
      );
    });
  }
}
