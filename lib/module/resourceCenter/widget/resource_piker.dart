import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../components/Common_appbar.dart';
import '../../../components/bahamas_button.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../small-widgets/app_assets.dart';
import '../../../small-widgets/app_colors.dart';

class ResourcePiker extends StatelessWidget {
  const ResourcePiker({super.key});

  double responsiveSize(double size) {
    return size;
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: CommonAppbar(
          title: "Resource Centre",
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.04, vertical: screenHeight * 0.022),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 4,
                          offset: const Offset(0, 0),
                        ),
                      ],
                      borderRadius: BorderRadius.all(Radius.circular(9.0)),
                      border: Border.all(color: Colors.grey.shade100),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: responsiveSize(8.0)),
                      child: const TextField(
                        decoration: InputDecoration(
                          hintText: 'Search name',
                          prefixIcon: Icon(Icons.search),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                CircleAvatar(
                  radius: 23,
                  backgroundColor: const Color(0XFF00778B),
                  child: IconButton(
                    icon: const Icon(
                      Icons.filter_alt_outlined,
                      color: Colors.white,
                    ),
                    onPressed: () {
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: screenHeight * 0.003),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 15),
                child: ListView.builder(
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return Container(
                      padding: EdgeInsets.all(screenWidth * 0.025),
                      margin: EdgeInsets.only(bottom: screenHeight * 0.024),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 4,
                            offset: const Offset(0, 0),
                          ),
                        ],
                        borderRadius: BorderRadius.circular(9.0),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              BahamasTextWidget(
                                  text: "Constituency Budget 2025",
                                  color: AppColors.blackBlue,
                                  fontSize: screenWidth * 0.04,
                                  fontWeight: FontWeight.w700),
                              Text("28 Feb, 2025 11:30 AM",style: TextStyle(color: Color(0XFF555555),fontSize: 9),)
                            ],
                          ),
                          SizedBox(height: screenHeight * 0.0097),
                          BahamasTextWidget(
                              text:
                              "Lorem ipsum dolor sit amet consectetur. Scelerisque nibh tincidunt volutpat praesent...",
                              textAlign: TextAlign.start,
                              color: AppColors.grey,
                              fontSize: screenWidth * 0.026,
                              fontWeight: FontWeight.w500),
                          SizedBox(height: screenHeight * 0.012),
                          BahamasTextWidget(
                              text: "Attachment",
                              color: AppColors.grey,
                              fontSize: screenWidth * 0.028,
                              fontWeight: FontWeight.w600),
                          SizedBox(height: screenHeight * 0.012),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: screenWidth * 0.025,
                                vertical: screenHeight * 0.0061),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                border: Border.all(
                                    width: screenWidth * 0.0025,
                                    color: AppColors.greyEC)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(AppAssets.fileIcon,
                                    width: screenWidth * 0.1,
                                    height: screenHeight * 0.030),
                                SizedBox(width: screenWidth * 0.010),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    BahamasTextWidget(
                                        text: "image_png",
                                        color: AppColors.blackBlue,
                                        fontSize: screenWidth * 0.034,
                                        fontWeight: FontWeight.w500),
                                    BahamasTextWidget(
                                        text: "1mb",
                                        color: AppColors.blackBlue,
                                        fontSize: screenWidth * 0.034,
                                        fontWeight: FontWeight.w500),
                                  ],
                                ),
                                const Spacer(),
                                GestureDetector(
                                    onTap: () {
                                      // Action for eye icon
                                    },
                                    child: Image.asset(AppAssets.eye,
                                        width: screenWidth * 0.06,
                                        height: screenHeight * 0.029)),
                                SizedBox(width: screenWidth * 0.035),
                                Image.asset(AppAssets.dawalod,
                                    width: screenWidth * 0.06,
                                    height: screenHeight * 0.029),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ManageDateAndText extends StatelessWidget {
  final String date;
  final String text;
  const ManageDateAndText({
    super.key,
    required this.date,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Expanded(
      flex: 1,
      child: Container(
        padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.025, vertical: screenHeight * 0.0061),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: AppColors.primaryLight,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(AppAssets.calendarProfileIcon,
                width: screenWidth * 0.035, height: screenHeight * 0.017),
            SizedBox(width: screenWidth * 0.012),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BahamasTextWidget(
                    text: date,
                    textAlign: TextAlign.start,
                    color: AppColors.grey,
                    fontSize: screenWidth * 0.026,
                    fontWeight: FontWeight.w600),
                BahamasTextWidget(
                    text: text,
                    textAlign: TextAlign.start,
                    color: AppColors.grey,
                    fontSize: screenWidth * 0.026,
                    fontWeight: FontWeight.w500),
              ],
            )
          ],
        ),
      ),
    );
  }
}
