import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../components/Common_appbar.dart';
import '../../../components/bahamas_button.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../components/sizes_box.dart';
import '../../../small-widgets/app_assets.dart';
import '../../../small-widgets/app_colors.dart';

class LivestreamScreen extends StatefulWidget {
  const LivestreamScreen({super.key});

  @override
  State<LivestreamScreen> createState() => _LiveEventDetailsScreenState();
}

enum RsvpOption { yes, no }

class _LiveEventDetailsScreenState extends State<LivestreamScreen> {
  RsvpOption? _selectedOption;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "General Event Details"),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ListView(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              children: [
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
                                horizontal: 12,
                                vertical: 8,
                              ),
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
                                        color: AppColors.white,
                                        width: 1,
                                      ),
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
                                  textAlign: TextAlign.left,
                                  text: "Event name",
                                  fontWeight: FontWeight.bold,
                                  fontSize: 17,
                                ),
                                SizedBox(height: 7),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.location_on_outlined,
                                      size: 19,
                                      color: AppColors.grey,
                                    ),
                                    SizedBox(width: 4),
                                    Expanded(
                                      child: BahamasTextWidget(
                                        textAlign: TextAlign.left,
                                        text:
                                        "6391 Elgin St. Celina, Delaware 10299",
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
                                      Icons.location_on_outlined,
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
                                      Icons.location_on_outlined,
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
                          Image.asset(AppAssets.gpsIcon, height: 55, width: 55),
                        ],
                      ),
                      SizedBox(height: 15),
                      BahamasTextWidget(
                        textAlign: TextAlign.left,
                        text:
                        "Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus",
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
                            text: "Yes, I Will Attend",
                          ),
                          _buildRsvpOption(
                            value: RsvpOption.no,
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
                      BahamasButton(
                        height: 60,
                        radius: BorderRadius.circular(98),
                        width: MediaQuery.of(context).size.width,
                        onTap: () {
                        },
                        buttonText: "Submit",
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRsvpOption({required RsvpOption value, required String text}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedOption = value;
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
