import 'package:bahamas_constituent/utils/app_imports.dart';

import '../../massage/pages/massage_screen.dart';
import '../../mp_team/pages/mp_team_screen.dart';
import '../../my_profile/provider/profile_provider.dart';
import '../provider/dashboard_provider.dart';
import 'home_screen.dart';

class BottomSheetScreen extends StatefulWidget {
  const BottomSheetScreen({super.key});

  @override
  State<BottomSheetScreen> createState() => _DashboardTabScreenState();
}

class _DashboardTabScreenState extends State<BottomSheetScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final profileProvider = Provider.of<ProfileProvider>(
        context,
        listen: false,
      );
      profileProvider.fetchProfile();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> widgetOptions = <Widget>[
      HomeScreen(),
      MPTeamScreen(),
      MessageScreen(),
    ];
    return Consumer<DashboardProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          extendBody: true,
          bottomNavigationBar: Container(
            height: 80.h,
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  width: 1,
                  color: AppColors.grey.withOpacity(0.3),
                ),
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
                          color:
                              isSelected ? AppColors.primary : AppColors.grey,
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
      },
    );
  }
}
