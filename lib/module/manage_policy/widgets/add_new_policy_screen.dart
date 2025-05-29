
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../components/Common_appbar.dart';
import '../../../components/bahamas_button.dart';
import '../../../components/bahamas_text_field.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../small-widgets/app_assets.dart';
import '../../../small-widgets/app_colors.dart' show AppColors;
import '../provider/policy_provider.dart';

class AddNewPolicyScreen extends StatelessWidget {
  const AddNewPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: CommonAppbar(title: 'Add new policy'),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04, vertical: screenHeight * 0.024),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BahamasTextFormField(
                label: "Policy Title",
                hintText: "Enter policy title",
                // inputFormatters: [LengthLimitingTextInputFormatter(15)],
              ),
              BahamasTextFormField(
                label: "Policy Description",
                hintText: "Enter small description",
                maxLines: 5,
                contentPadding: EdgeInsets.symmetric(horizontal: screenWidth * 0.025, vertical: screenHeight * 0.008),
              ),
              BahamasTextFormField(
                label: "Full Policy Content",
                hintText: "Enter policy content",
                maxLines: 5,
                inputFormatters: [LengthLimitingTextInputFormatter(300)],
                onChanged: (val) {
                  context.read<PolicyProvider>().policyProviderSS();
                },
                controller: context.read<PolicyProvider>().policyContentController,
                contentPadding: EdgeInsets.symmetric(horizontal: screenWidth * 0.025, vertical: screenHeight * 0.008),
              ),
              SizedBox(height: screenHeight * 0.012),
              Row(
                children: [
                  Image.asset(AppAssets.smaile, height: screenWidth * 0.03, width: screenWidth * 0.03),
                  SizedBox(width: screenWidth * 0.0375),
                  Image.asset(AppAssets.hash, height: screenWidth * 0.03, width: screenWidth * 0.03),
                  SizedBox(width: screenWidth * 0.0375),
                  Image.asset(AppAssets.pdf, height: screenWidth * 0.03, width: screenWidth * 0.03),
                  const Spacer(),
                  Consumer<PolicyProvider>(
                    builder: (BuildContext context, controller, Widget? child) => Text("${controller.policyContentController.text.length}/300",
                        style: GoogleFonts.montserrat(fontSize: screenWidth * 0.0325, fontWeight: FontWeight.w500, color: AppColors.grey)),
                  )
                ],
              ),
              SizedBox(height: screenHeight * 0.024),
              BahamasTextWidget(text: "Category Tags", color: AppColors.blackBlue, fontSize: screenWidth * 0.035, fontWeight: FontWeight.w600),
              SizedBox(height: screenHeight * 0.012),
              Consumer<PolicyProvider>(
                builder: (BuildContext context, controller, Widget? child) {
                  return Container(
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.4),
                          blurRadius: 4,
                          offset: const Offset(0, 0),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.0375),
                      child: DropdownButton(
                        hint: const Text('Select category'),
                        isExpanded: true,
                        underline: const SizedBox(),
                        value: controller.category,
                        icon: Icon(Icons.keyboard_arrow_down_outlined, color: AppColors.blackBlue, size: screenWidth * 0.0675),
                        items: controller.categoryList.map((area) {
                          return DropdownMenuItem(
                              value: area,
                              child: Text(
                                area.toString(),
                                style: GoogleFonts.montserrat(fontSize: screenWidth * 0.035, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
                              ));
                        }).toList(),
                        onChanged: (value) {
                          controller.changeCategory((value ?? "").toString());
                        },
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: screenHeight * 0.024),
              BahamasTextWidget(text: "Effective Date", color: AppColors.blackBlue, fontSize: screenWidth * 0.035, fontWeight: FontWeight.w600),
              SizedBox(height: screenHeight * 0.012),
              Consumer<PolicyProvider>(
                builder: (BuildContext context, controller, Widget? child) {
                  return Container(
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.4),
                          blurRadius: 4,
                          offset: const Offset(0, 0),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.0375, vertical: screenHeight * 0.02),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          BahamasTextWidget(
                              text: controller.selectedDate != null ? DateFormat('dd MMM yyyy').format(controller.selectedDate!) : "Select date",
                              color: controller.selectedDate != null ? AppColors.blackBlue : AppColors.placeholder,
                              fontSize: screenWidth * 0.035,
                              fontWeight: FontWeight.w500),
                          GestureDetector(
                              onTap: () => controller.pickDate(context),
                              child: Image.asset(AppAssets.calendarProfileIcon, height: screenWidth * 0.05, width: screenWidth * 0.05)),
                        ],
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: screenHeight * 0.036),
              BahamasButton(
                  textStyle: GoogleFonts.montserrat(
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: screenWidth * 0.04,
                  ),
                  radius: BorderRadius.circular(screenWidth * 0.25),
                  onTap: () {},
                  buttonText: 'Publish', width: null, height: null,)
            ],
          ),
        ),
      ),
    );
  }
}

