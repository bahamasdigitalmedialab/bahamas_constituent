
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:bahamas_constituent/components/Common_appbar.dart';
import '../../../small-widgets/app_assets.dart';
import '../widget/faq_notification.dart';

class FaqsScreen extends StatelessWidget {
  const FaqsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> resourceItems = [
      {
        'title': "MP’s Duties",
        'image': AppAssets.duties2,
        'showNotificationDot': false,
        'visible': true,
      },
      {
        'title': "Community Programs",
        'image': AppAssets.comm2,
        'showNotificationDot': false,
        'visible': true,
      },
      {
        'title': "Issue reporting & resolution",
        'image': AppAssets.issue2,
        'showNotificationDot': false,
        'visible': true,
      },
      {
        'title': "Events & public appearances",
        'image': AppAssets.event2,
        'showNotificationDot': false,
        'visible': true,
      },
    ];

    return Scaffold(
      appBar: CommonAppbar(title: "Faq's"),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: GestureDetector(
          onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=> FaqsNotification()));
          },
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 15.0,
              mainAxisSpacing: 15.0,
              childAspectRatio: 0.9,
            ),
            itemCount: resourceItems.length,
            itemBuilder: (context, index) {
              final item = resourceItems[index];
              return ForumsNotifications(
                title: item['title'],
                image: item['image'],
                showNotificationDot: item['showNotificationDot'],
                isVisible: item['visible'],
              );
            },
          ),
        ),
      ),
    );
  }
  Widget ForumsNotifications({
    required String title,
    required String image,
    bool showNotificationDot = false,
    bool isVisible = true,
  }) {
    return Opacity(
      opacity: isVisible ? 1.0 : 0.0,
      child: IgnorePointer(
        ignoring: !isVisible,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
            boxShadow: [
              BoxShadow(blurRadius: 4, color: Colors.grey.withOpacity(0.2))
            ],
          ),
          child: GestureDetector(
            onTap: isVisible
                ? () {
            }
                : null,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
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
                        color: Color(0XFFFCF1E8),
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
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.nunitoSans(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF0D0221),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
