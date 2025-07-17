import 'package:bahamas_constituent/screens/event_calender/provider/event_provider.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';
import 'package:cached_network_image/cached_network_image.dart';

class RsvpSubmitScreen extends StatefulWidget {
  final String eventId;
  const RsvpSubmitScreen({super.key, required this.eventId});

  @override
  State<RsvpSubmitScreen> createState() => _RsvpSubmitScreenState();
}

enum RsvpOption { yes, no }

class _RsvpSubmitScreenState extends State<RsvpSubmitScreen> {
  RsvpOption? _selectedOption;
  dynamic selectedOption;
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final provider = Provider.of<EventProvider>(context, listen: false);
      provider.fetchEventDetail(widget.eventId);
    },);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    // int index = 0;
    return Scaffold(
      appBar: CommonAppbar(title: "Rsvp General Event Details"),
      body: Consumer<EventProvider>(
        builder: (context, eventProvider, child) {
          final eventData = eventProvider.eventDetailModel;
          eventProvider.imageIndex = 0;
          return eventProvider.isLoading ? Center(child: CircularProgressIndicator(),) :RefreshIndicator(
            onRefresh: () => eventProvider.fetchEventDetail(widget.eventId),

            child: ListView(

              children: [
                if(eventData == null )
                  BahamasTextWidget(text: "Event Detail Not Found",),
                if(eventData != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 20,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: CachedNetworkImage(
                                  imageUrl: eventData.image![eventProvider.imageIndex],
                                  height: 170,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                )
                            ),
                            Positioned(
                              top: 10,
                              left: 10,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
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
                            eventData.image?.isEmpty ?? true ? SizedBox.shrink():Positioned(
                              bottom: 5,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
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

                                  // List.generate(
                                  //   6,
                                  //       (index) => Container(
                                  //     margin: EdgeInsets.only(right: 5),
                                  //     width: 47,
                                  //     height: 47,
                                  //     decoration: BoxDecoration(
                                  //       borderRadius: BorderRadius.circular(5),
                                  //       border: Border.all(
                                  //         color: AppColors.white,
                                  //         width: 1,
                                  //       ),
                                  //     ),
                                  //     child: ClipRRect(
                                  //       borderRadius: BorderRadius.circular(5),
                                  //       child: Image.asset(
                                  //         AppAssets.banner1,
                                  //         width: 47,
                                  //         height: 47,
                                  //         fit: BoxFit.cover,
                                  //       ),
                                  //     ),
                                  //   ),
                                  // ),
                                ),
                              ),
                            ),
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

                        SizedBox(height: 18),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "RVSP To Event",
                              style: TextStyle(
                                fontFamily: GoogleFonts.cairo().fontFamily,
                                fontSize: 17,
                              ),
                            ),
                            _buildRsvpOption(
                              value: RsvpOption.yes,
                              selected: "Yes",
                              text: "Yes, I Will Attend",
                            ),
                            _buildRsvpOption(
                              value: RsvpOption.no,
                              selected: "No",
                              text: "No, I Can't Attend",
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "Note: ",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: AppColors.red,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                    TextSpan(
                                      text: "attending this event will earn ",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color:
                                        AppColors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                    TextSpan(
                                      text: "10 good citizen.",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color:
                                        AppColors.black,
                                        fontWeight:
                                        FontWeight
                                            .bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 14,),
                        eventProvider.buttonLoading ? Center(child: CircularProgressIndicator(),): BahamasButton(
                          height: 60,
                          radius: BorderRadius.circular(98),
                          width: MediaQuery.of(context).size.width,
                          onTap: () {
                            if(selectedOption == null){
                              Utils.toastMessage("Please Select Your RSVP Value");
                            }
                            else{
                              eventProvider.submitRsvp(selectedOption, eventData.sId);}
                          },
                          buttonText: "Submit",
                        ),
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

  Widget _buildRsvpOption({required RsvpOption value, required String text, required String selected}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedOption = value;
            selectedOption = selected;


          });
        },
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: const Color(0xFFE49940), width: 2),
                color: _selectedOption == value
                    ? const Color(0xFFE49940)
                    : Colors.transparent,
              ),
              child:
              _selectedOption == value
                  ? Icon(Icons.check, size: 18, color: AppColors.white)
                  : null,
            ),
            const SizedBox(width: 10),
            BahamasTextWidget(text: text, color: AppColors.black, fontSize: 14),
          ],
        ),
      ),
    );
  }
}
