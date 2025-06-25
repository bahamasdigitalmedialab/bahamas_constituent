import 'package:bahamas_constituent/screens/event_calender/provider/event_provider.dart';

import '../../../components/bahamas_button.dart';
import '../../../utils/app_imports.dart';

class GeneralEventDetails extends StatefulWidget {
 final String eventId;
  const GeneralEventDetails({super.key, required this.eventId});

  @override
  State<GeneralEventDetails> createState() => _GeneralEventDetailsState();
}

class _GeneralEventDetailsState extends State<GeneralEventDetails> {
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
    return Scaffold(
      appBar: CommonAppbar(title: "Completed General Event Details"),
      body: ListView(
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
                      child: Image.asset(
                        AppAssets.banner1,
                        height: 170,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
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
                          text: 'General Event',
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
                          children: List.generate(
                            6,
                                (index) => Container(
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
                                child: Image.asset(
                                  AppAssets.banner1,
                                  width: 47,
                                  height: 47,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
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
                          Text(
                            "Event Name",
                            style: TextStyle(
                                fontFamily: GoogleFonts.poppins().fontFamily,
                                fontSize: 17),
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
                                  text: "6391 Elgin St. Celina, Delaware 10299",
                                  fontSize: 12,
                                  color: AppColors.blackBlue,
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
                                  text: "06 April 2025 | 6pm-8pm ",
                                  fontSize: 12,
                                  color: AppColors.blackBlue,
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
                                  text: "Attendees 150+",
                                  fontSize: 12,
                                  color: AppColors.blackBlue,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 10),
                    Image.asset(
                      AppAssets.gpsIcon,
                      height: 55,
                      width: 55,
                    ),
                  ],
                ),
                SizedBox(height: 16),
                BahamasTextWidget(
                  textAlign: TextAlign.left,
                  text:
                  "Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus",
                  fontSize: 12,
                  color: AppColors.grey,
                ),
                SizedBox(height: 174),
                SizedBox(
                  width: screenWidth - (2 * 15),
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () {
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
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}