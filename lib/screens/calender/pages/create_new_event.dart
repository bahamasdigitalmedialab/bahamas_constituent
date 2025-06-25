
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../components/Common_appbar.dart';
import '../../../components/bahamas_button.dart';
import '../../../components/bahamas_text_field.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../components/sizes_box.dart';
import '../../../small-widgets/app_colors.dart';
import '../../../utils/routes/routes.dart';
import '../../authentication/provider/authentication_provider.dart';

class CreateNewEvent extends StatefulWidget {
  const CreateNewEvent({super.key});

  @override
  State<CreateNewEvent> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<CreateNewEvent> {
  @override
  Widget build(BuildContext context) {
    final signupFormKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: CommonAppbar(title: 'Create New event'),
      body: Consumer<AuthenticationProvider>(
          builder: (context, authProvider, child) {
            return Form(
              key: signupFormKey,
              child: ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      children: [
                        BahamasTextFormField(
                          label: "Select Category",
                          hintText: "Select Category",
                          inputFormatters: [LengthLimitingTextInputFormatter(25)],
                          suffixIcon: Icon(Icons.keyboard_arrow_down_sharp),
                        ),
                        // Email
                        BahamasTextFormField(
                          label: "Enter Title",
                          hintText: "Enter Event Title",
                          inputFormatters: [LengthLimitingTextInputFormatter(25)],
                        ),
                        // Password
                        BahamasTextFormField(
                          label: "Place and value",
                          hintText: "Enter Place and value",
                          inputFormatters: [LengthLimitingTextInputFormatter(25)],
                          suffixIcon: Icon(Icons.location_on_outlined),
                        ),
                        //Confirm Password
                        BahamasTextFormField(
                          label: "Data & Time (Start to Stop)",
                          hintText: "Enter Data & time",
                          inputFormatters: [LengthLimitingTextInputFormatter(25)],
                        ),
                        BahamasTextFormField(
                          label: "Event Description",
                          hintText: "Enter Event Description",
                          inputFormatters: [LengthLimitingTextInputFormatter(25)],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                  right: 12, top: 6, bottom: 8),
                              child: BahamasTextWidget(
                                text: "Upload Images",
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.blackBlue,
                              ),
                            ),
                            Container(
                              width: w,
                              padding: EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.4),
                                    blurRadius: 4,
                                    offset: Offset(0, 0),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    height: 50,
                                    width: 50,
                                    decoration: BoxDecoration(
                                      color: AppColors.secondary,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: Icon(
                                        Icons.file_upload_outlined,
                                        color: AppColors.white,
                                      ),
                                    ),
                                  ),
                                  hSizedBox1,
                                  BahamasTextWidget(
                                    text: "Upload Images",
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.blackBlue,
                                  ),
                                  hSizedBox1,
                                  BahamasTextWidget(
                                    text: "jpeg,png,",
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.grey,
                                  ),
                                ],
                              ),
                            ),
                            hSizedBox2,
                            BahamasButton(
                              height: 60,
                              radius: BorderRadius.circular(98),
                              width: MediaQuery.of(context).size.width,
                              onTap: () {
                                authProvider.updateIsRegister(true);
                                Navigator.pushNamed(
                                    context, AppRoutes.otpVerification);
                              },
                              buttonText: "Create Event",
                            ),
                          ],
                        )
                      ],
                    ),
                  )
                ],
              ),
            );
          }),
    );
  }
}
