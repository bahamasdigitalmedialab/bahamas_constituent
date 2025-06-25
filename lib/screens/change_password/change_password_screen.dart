
import 'package:bahamas_constituent/screens/change_password/provider/change_password_provider.dart' show ChangePasswordProvider;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../components/Common_appbar.dart';
import '../../components/bahamas_button.dart';
import '../../components/bahamas_text_field.dart';
import '../../small-widgets/app_colors.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: CommonAppbar(title: "Change Password"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04, vertical: screenHeight * 0.024),
          child: Consumer<ChangePasswordProvider>(
            builder: (BuildContext context, controller, Widget? child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BahamasTextFormField(
                    label: "Current Password",
                    hintText: "Current Password",
                    isPassword: true,
                    obscureText: controller.isCurrentPassStatus,
                    onVisibilityIconTap: () {
                      controller.changeCurrentPassStatus();
                    },
                    controller: controller.currentPassController,
                  ),
                  BahamasTextFormField(
                    label: "New Password",
                    hintText: "New Password",
                    isPassword: true,
                    obscureText: controller.isNewPassStatus,
                    onVisibilityIconTap: () {
                      controller.changeNewPassStatus();
                    },
                    controller: controller.newPassController,
                  ),
                  BahamasTextFormField(
                    label: "Re-Enter New Password",
                    hintText: "Re-Enter Password",
                    isPassword: true,
                    obscureText: controller.isReEnterNewPassStatus,
                    onVisibilityIconTap: () {
                      controller.changeReEnterNewPassStatus();
                    },
                    controller: controller.reEnterNewPassController,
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
                      buttonText: 'Update Password', height: null, width: null,)
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

