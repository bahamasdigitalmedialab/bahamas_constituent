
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
  // Future<void> location() async {
  //   bool serviceEnabled;
  //   currentLocation.PermissionStatus permissionGranted;
  //   currentLocation.LocationData locationData;
  //   serviceEnabled = await currentLocation.Location().serviceEnabled();
  //   if (!serviceEnabled) {
  //     serviceEnabled =
  //     await currentLocation.Location().requestService();
  //     if (!serviceEnabled) {
  //       return;
  //     }
  //   }
  //
  //   permissionGranted =
  //   await currentLocation.Location().hasPermission();
  //   if (permissionGranted == currentLocation.PermissionStatus.denied) {
  //     permissionGranted =
  //     await currentLocation.Location().requestPermission();
  //     if (permissionGranted !=
  //         currentLocation.PermissionStatus.granted) {
  //       return;
  //     }
  //   }
  //
  //   locationData = await currentLocation.Location().getLocation();
  //   var place =
  //   locationData.latitude == null || locationData.longitude == null
  //       ? []
  //       : await placemarkFromCoordinates(
  //       locationData.latitude!, locationData.longitude!);
  //   setState(() {
  //     userLocation = place.isEmpty
  //         ? 'N/a'
  //         : '${place.first.locality!}, ${place.first.country!}';
  //   });
  //   final provider =  Provider.of<ProfileProvider>(context, listen: false);
  //   provider.locationSet('${place.first.locality!}, ${place.first.country!}');
  //   // WidgetsBinding.instance.addPostFrameCallback((_) async {
  //   //   // var role = sp?.getStringList(LocalConfig.roles);
  //   //
  //   // });
  //
  // }
  Future<void> location() async {
    final loc = currentLocation.Location();
    try {
      // 1. Check if location service is enabled
      bool serviceEnabled = await loc.serviceEnabled();
      if (!serviceEnabled) {
        serviceEnabled = await loc.requestService();
        if (!serviceEnabled) {
          debugPrint("Location service not enabled.");
          return;
        }
      }

      // 2. Check and request permission
      currentLocation.PermissionStatus permissionGranted = await loc.hasPermission();
      if (permissionGranted == currentLocation.PermissionStatus.denied) {
        permissionGranted = await loc.requestPermission();
        if (permissionGranted != currentLocation.PermissionStatus.granted) {
          debugPrint("Location permission not granted.");
          return;
        }
      }

      // 3. Get location
      final locationData = await loc.getLocation();

      if (locationData.latitude == null || locationData.longitude == null) {
        debugPrint("Location data is null.");
        return;
      }

      // 4. Reverse geocode
      final place = await placemarkFromCoordinates(
        locationData.latitude!,
        locationData.longitude!,
      );

      final address = place.isNotEmpty
          ? '${place.first.locality ?? 'Unknown'}, ${place.first.country ?? ''}'
          : 'N/A';

      // 5. Update UI safely
      if (mounted) {
        setState(() {
          userLocation = address;
        });
      }

      // 6. Update provider
      final provider = Provider.of<ProfileProvider>(context, listen: false);
      provider.locationSet(address);
    } catch (e) {
      debugPrint("Error fetching location: $e");
      // Optionally show an alert or toast
    }
  }

  @override
  void initState() {

    WidgetsBinding.instance.addPostFrameCallback((_) async{

      // await   location();
      // final profileProvider = Provider.of<ProfileProvider>(context, listen: false);
      context.read<ProfileProvider>().fetchProfile();
      // // final provider = Provider.of<NotificationProvider>(context, listen: false);
      context.read<NotificationProvider>().fetchNotifications();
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
           // margin: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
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
