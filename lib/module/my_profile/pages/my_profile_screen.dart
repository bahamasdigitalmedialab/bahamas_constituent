
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../components/Common_appbar.dart';
import '../../../components/bahamas_button.dart' show BahamasButton;
import '../../../components/bahamas_text_field.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../small-widgets/app_assets.dart';
import '../../../small-widgets/app_colors.dart';
import '../provider/my_profile_provider.dart';

class MyProfileScreen extends StatefulWidget {
  const MyProfileScreen({super.key});

  @override
  State<MyProfileScreen> createState() => _MyProfileScreenState();
}

class _MyProfileScreenState extends State<MyProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: CommonAppbar(title: "My Profile"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04, vertical: screenHeight * 0.024),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.center,
                child: SizedBox(
                  height: screenHeight * 0.126,
                  width: screenWidth * 0.256,
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.primary.withOpacity(0.3), width: 2),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: Image.network(
                            "",
                            height: screenHeight * 0.123,
                            width: screenWidth * 0.256,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Image.asset(
                                AppAssets.user1,
                                height: screenHeight * 0.123,
                                width: screenWidth * 0.256,
                                fit: BoxFit.cover,
                              );
                            },
                          ),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 4,
                        child: InkWell(
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              builder: (context) {
                                return ListView(
                                  shrinkWrap: true,
                                  children: [
                                    SizedBox(height: screenHeight * 0.012),
                                    Center(
                                      child: Container(height: screenHeight * 0.0037, width: screenWidth * 0.102, color: AppColors.blackBlue),
                                    ),
                                    SizedBox(height: screenHeight * 0.03),
                                    Padding(
                                      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: InkWell(
                                              onTap: () {},
                                              child: Container(
                                                height: screenHeight * 0.055,
                                                decoration: BoxDecoration(
                                                  color: AppColors.primary,
                                                  borderRadius: BorderRadius.circular(10),
                                                ),
                                                child: Center(
                                                  child: Text("Camera",
                                                      style: GoogleFonts.poppins(fontSize: screenWidth * 0.04, fontWeight: FontWeight.w600, color: AppColors.white)),
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: screenWidth * 0.025),
                                          Expanded(
                                            child: InkWell(
                                              onTap: () {},
                                              child: Container(
                                                height: screenHeight * 0.055,
                                                decoration: BoxDecoration(
                                                  color: AppColors.primary,
                                                  borderRadius: BorderRadius.circular(10),
                                                ),
                                                child: Center(
                                                  child: Text("Gallery",
                                                      style: GoogleFonts.poppins(fontSize: screenWidth * 0.04, fontWeight: FontWeight.w600, color: AppColors.white)),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          child: Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                            child: Icon(
                              Icons.camera_alt_outlined,
                              color: AppColors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              BahamasTextFormField(
                label: "Full Name",
                hintText: "Esther Howard",
              ),
              BahamasTextFormField(
                label: "Email Address",
                hintText: "esther.howard@gmail.com",
              ),
              BahamasTextFormField(
                label: "Gender",
                hintText: "Male",
                suffixIcon: Icon(Icons.male_rounded,color: Colors.black,),
              ),
              BahamasTextFormField(
                label: "Date of Birth",
                hintText: "Select interest",
                suffixIcon: Icon(Icons.keyboard_arrow_down_outlined),
              ),
              BahamasTextFormField(
                label: "Interests   ",
              ),
              SizedBox(height: screenHeight * 0.036),
              BahamasButton(
                  textStyle: GoogleFonts.montserrat(
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: screenWidth * 0.050,
                  ),
                  radius: BorderRadius.circular(screenWidth * 0.25),
                  onTap: () {},
                  buttonText: 'Save Change', width: null, height: null,)
            ],
          ),
        ),
      ),
    );
  }
}

