import 'package:bahamas_constituent/screens/notification/providers/notification_provider.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import '../../utils/app_imports.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {

  List daysList = ["Today", "Yesterday", "Monday"];
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final provider = Provider.of<NotificationProvider>(context, listen: false);
      provider.fetchNotifications();
    },);
    super.initState();
  }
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
      body: Consumer<NotificationProvider>(
        builder: (context, provider, child) {
          final groups = provider.groupedNotifications;
          if (provider.isLoading) {
            return Center(child: CircularProgressIndicator());
          }



          return  RefreshIndicator(
            onRefresh: () {
              return provider.fetchNotifications();
            },
            child: ListView(physics: AlwaysScrollableScrollPhysics(),

              children: [
                if (groups.isEmpty)
                  SizedBox(
                      height: MediaQuery.of(context).size.height * 0.9,
                      child: Center(child: BahamasTextWidget(text: "No notifications found."))),
                if (groups.isNotEmpty)
                  ListView.builder(
                    shrinkWrap: true,
                    physics: AlwaysScrollableScrollPhysics(),
                    itemCount: groups.length,
                    padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
                    itemBuilder: (context, index) {
                      var daysName = daysList[index];
                      final group = groups[index];
                      final items = group.notifications;
                      return Padding(
                        padding: EdgeInsets.only(bottom: 20.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            BahamasTextWidget(
                              text: group.id,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.black,
                            ),
                            Column(children: items.map((noti) {
                              return Slidable(
                                closeOnScroll: true,
                                endActionPane: ActionPane(extentRatio: .21, motion: const ScrollMotion(), children: [
                                  InkWell(
                                    onTap : (){
                                      provider.deleteNotification(notificationId: noti.id);
                                    },
                                    child: Container(
                                      width: MediaQuery.of(context).size.width * .18,
                                      color: AppColors.red,
                                      child: Center(
                                        child: Image.asset(AppAssets.deleteIcon, width: 25.w, height: 25.w),
                                      ),
                                    ),
                                  )
                                ]),
                                child: InkWell(
                                  onTap: () => provider.readNotification(notificationId: noti.id),
                                  child: ListTile(
                                    contentPadding: EdgeInsets.zero,
                                    leading: Image.asset(AppAssets.iconTemple, height: 40.w, width: 40.w),

                                    title: BahamasTextWidget(
                                      text: noti.title,
                                      fontSize: 16.sp,
                                      textAlign: TextAlign.start,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.black,
                                    ),
                                    subtitle: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,

                                      children: [
                                        BahamasTextWidget(
                                          text: noti.message,
                                          fontSize: 11.sp,
                                          textAlign: TextAlign.start,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,

                                          fontWeight: FontWeight.w400,
                                          color: AppColors.black,
                                        ),
                                        SizedBox(height: 5.h),
                                        Align(
                                          alignment: Alignment.centerRight,
                                          child: BahamasTextWidget(
                                            text: changeDateFormat(noti.startDate),
                                            fontSize: 11.sp,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },).toList(),),
                            // ListView.builder(
                            //   padding: EdgeInsets.zero,
                            //   itemCount: 4,
                            //   physics: NeverScrollableScrollPhysics(),
                            //   shrinkWrap: true,
                            //   itemBuilder: (BuildContext context, int index2) {
                            //     return Slidable(
                            //       endActionPane: ActionPane(extentRatio: .25, motion: const ScrollMotion(), children: [
                            //         Container(
                            //           width: MediaQuery.of(context).size.width * .23,
                            //           color: AppColors.red,
                            //           child: Center(
                            //             child: Image.asset(AppAssets.iconDelect, width: 25.w, height: 25.w),
                            //           ),
                            //         )
                            //       ]),
                            //       child: ListTile(
                            //         contentPadding: EdgeInsets.zero,
                            //         leading: Image.asset(AppAssets.iconTemple, height: 40.w, width: 40.w),
                            //         title: BahamasTextWidget(
                            //           text: "Lorem ipsum dolor sit amet ",
                            //           fontSize: 16.sp,
                            //           textAlign: TextAlign.start,
                            //           fontWeight: FontWeight.w600,
                            //           color: AppColors.black2424,
                            //         ),
                            //         subtitle: Column(
                            //           crossAxisAlignment: CrossAxisAlignment.start,
                            //           children: [
                            //             BahamasTextWidget(
                            //               text: "Eget tortor ultricies turpis at pellentesque fam",
                            //               fontSize: 11.sp,
                            //               textAlign: TextAlign.start,
                            //               fontWeight: FontWeight.w400,
                            //               color: AppColors.black2424,
                            //             ),
                            //             SizedBox(height: 5.h),
                            //             Align(
                            //               alignment: Alignment.centerRight,
                            //               child: BahamasTextWidget(
                            //                 text: "12:20  10/05/2024",
                            //                 fontSize: 11.sp,
                            //                 fontWeight: FontWeight.w400,
                            //                 color: AppColors.black4848,
                            //               ),
                            //             ),
                            //           ],
                            //         ),
                            //       ),
                            //     );
                            //   },
                            // ),
                          ],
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

