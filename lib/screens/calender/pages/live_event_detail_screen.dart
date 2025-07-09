import 'package:bahamas_constituent/screens/event_calender/provider/event_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../utils/app_imports.dart';

class LiveEventDetailScreen extends StatefulWidget {
 final String eventId;
  const LiveEventDetailScreen({super.key, required this.eventId});

  @override
  State<LiveEventDetailScreen> createState() => _LiveEventDetailScreenState();
}

class _LiveEventDetailScreenState extends State<LiveEventDetailScreen> {
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final provider = Provider.of<EventProvider>(context, listen:  false);
      provider.fetchEventDetail(widget.eventId);
    },);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    // int index = 0;
    return Scaffold(
      appBar: CommonAppbar(title: "General Event Details"),
      body: Consumer<EventProvider>(
        builder: (context, eventProvider, child) {
          final eventData = eventProvider.eventDetailModel;
          eventProvider.imageIndex = 0;
          return  eventProvider.isLoading ? Center(child: CircularProgressIndicator(),) :

          RefreshIndicator(
            onRefresh: () => eventProvider.fetchEventDetail(widget.eventId),
            child: ListView(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: CachedNetworkImage(
                                imageUrl: eventData!.image![eventProvider.imageIndex],
                              height: 170,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            )
                          ),
                          // ClipRRect(
                          //   borderRadius: BorderRadius.circular(12),
                          //   child: Image.asset(
                          //     AppAssets.banner1,
                          //     height: 170,
                          //     width: double.infinity,
                          //     fit: BoxFit.cover,
                          //   ),
                          // ),
                          Positioned(
                            top: 10,
                            left: 10,
                            child: Container(
                              padding:
                              EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.green,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: BahamasTextWidget(
                                textAlign: TextAlign.left,
                                text: eventData.category?.name ?? "General Event",
                                color: AppColors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 5,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                              child: Row(
                                children: eventData.image!.map((e) {
                                  return InkWell(
                                    onTap: () => eventProvider.setImageIndex(eventData.image!.indexOf(e)),
                                    child: Container(
                                      margin: EdgeInsets.only(right: 5),
                                      width: 47,
                                      height: 47,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        border: Border.all(
                                            color: AppColors.white, width: 1),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(5),
                                        child:CachedNetworkImage(imageUrl: e,
                                          width: 47,
                                          height: 47,
                                          fit: BoxFit.cover,
                                        ),

                                        // Image.asset(
                                        //   AppAssets.banner1,
                                        //   width: 47,
                                        //   height: 47,
                                        //   fit: BoxFit.cover,
                                        // ),
                                      ),
                                    ),
                                  );
                                },).toList(),
                              ),
                            ),
                          ),
                          // Positioned(
                          //   bottom: 5,
                          //   child: Padding(
                          //     padding: const EdgeInsets.symmetric(
                          //         horizontal: 12, vertical: 8),
                          //     child: Row(
                          //       children: List.generate(
                          //         6,
                          //             (index) => Container(
                          //           margin: EdgeInsets.only(right: 5),
                          //           width: 47,
                          //           height: 47,
                          //           decoration: BoxDecoration(
                          //             borderRadius: BorderRadius.circular(5),
                          //             border: Border.all(
                          //                 color: AppColors.white, width: 1),
                          //           ),
                          //           child: ClipRRect(
                          //             borderRadius: BorderRadius.circular(5),
                          //             child: Image.asset(
                          //               AppAssets.banner1,
                          //               width: 47,
                          //               height: 47,
                          //               fit: BoxFit.cover,
                          //             ),
                          //           ),
                          //         ),
                          //       ),
                          //     ),
                          //   ),
                          // )
                        ],
                      ),
                      hSizedBox,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 6),
                                BahamasTextWidget(
                                  text:
                                  eventData.title ?? "",

            textAlign: TextAlign.start,
                                      // fontFamily: GoogleFonts.poppins().fontFamily,
                                    fontWeight:FontWeight.w600 ,
                                      fontSize: 24.sp
                                ),
                                SizedBox(height: 10),
                                Row(
                                  children: [
                                    Icon(Icons.location_on_outlined,
                                        size: 19, color: AppColors.grey),
                                    SizedBox(width: 4),
                                    Expanded(
                                      child: BahamasTextWidget(
                                        textAlign: TextAlign.left,
                                        text: eventData.venue ?? "",
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.black,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.calendar_today_outlined,
                                      size: 19,
                                      color: AppColors.grey,
                                    ),
                                    SizedBox(width: 4),
                                    Expanded(
                                      child: BahamasTextWidget(
                                        textAlign: TextAlign.left,
                                        text: "${changeDateFormatDDMMYYYY(eventData.date)} | ${eventData.time} - ${eventData.endTime} ",
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.black,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.people_alt_outlined,
                                      size: 19,
                                      color: AppColors.grey,
                                    ),
                                    SizedBox(width: 4),
                                    Expanded(
                                      child: BahamasTextWidget(
                                        textAlign: TextAlign.left,
                                        text: "Attendees ${eventData.totalAttendees}+",
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.black,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 10),
                          GestureDetector(
                            onTap: () => eventProvider.openMapLocation(
                                eventData.latitude ?? 12.33,
                                eventData.longitude ?? 12.33,
                            ),
                            child: Image.asset(

                              AppAssets.gpsIcon,
                              height: 55,
                              width: 55,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      BahamasTextWidget(
                        textAlign: TextAlign.left,
                        text:
                        eventData.description ?? "",
                        fontSize: 12,
                        color: AppColors.grey,
                      ),
                      SizedBox(height: 174),
                    eventData.isLive?   SizedBox(
                        width: screenWidth - (2 * 15),
                        height: 60,
                        child: ElevatedButton(
                          onPressed: () {
                            eventProvider.joinLiveEvent(eventData.sId);
                          },
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.white,
                            backgroundColor: Color(0XFFFF0000),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25.0),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(AppAssets.liveDotIcon, height: 20),
                              SizedBox(width: 6),
                              Text(
                                'Join Live Stream',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontFamily: GoogleFonts.cairo().fontFamily,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ) : SizedBox.shrink(),
                    ],
                  ),
                ),
              ],
            ),
          );
        },

      ),
    );
  }
}