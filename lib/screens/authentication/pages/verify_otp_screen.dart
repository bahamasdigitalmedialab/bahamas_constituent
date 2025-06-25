
import 'package:bahamas_constituent/components/sizes_box.dart';
import 'package:bahamas_constituent/screens/authentication/pages/signup_screen.dart';
import 'package:bahamas_constituent/screens/authentication/provider/otp_provider.dart';
import 'package:bahamas_constituent/screens/authentication/provider/signup_provider.dart';
import 'package:bahamas_constituent/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';

import '../../../components/bahamas_button.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../components/sizes_box.dart';
import '../../../utils/routes/routes.dart';
import '../../../small-widgets/app_assets.dart';
import '../../../small-widgets/app_colors.dart';
import '../provider/authentication_provider.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});
  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}
TextEditingController otpController = TextEditingController();

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AuthenticationProvider>(context, listen: false).initTimer();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 80,
      height: 60,
      textStyle: TextStyle(fontSize: 20, color: Colors.black87),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(color: AppColors.primary, width: 2),
        boxShadow: [],
      ),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(color: AppColors.primary, width: 1.5),
        boxShadow: [],
      ),
    );
    return Scaffold(
      body: Consumer2<AuthenticationProvider, OtpProvider>(
          builder: (context, authProvider,otpProvider, child) {
        return Form(
          // key: authProvider.signinFormKey,
          child: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: IconButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        icon: Icon(
                          Icons.arrow_back_ios_rounded,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                    hSizedBox3,
                    Container(
                      height: 100,
                      width: 100,
                      padding: EdgeInsets.symmetric(horizontal: 25),
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle, color: AppColors.primary),
                      child: Image.asset(
                        AppAssets.logoWhite,
                        height: 70,
                      ),
                    ),
                    hSizedBox1,
                    BahamasTextWidget(
                      text: "Verify Account",
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackBlue,
                    ),
                    hSizedBox2,
                    BahamasTextWidget(text: "A 4 digit code has been sent to ",
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Color(0XFF555555),
                    ),
                    Consumer2<SignUpProvider, AuthenticationProvider>(builder: (context, value,authprovider, child) {
                      return  Text(
                        value.hideEmail(authprovider.emailController.text),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.blackBlue,
                        ),
                      );
                      //   RichText(
                      //   textAlign: TextAlign.center,
                      //   text: TextSpan(
                      //     text: "andrew",
                      //     style: TextStyle(
                      //       fontSize: 14,
                      //       fontWeight: FontWeight.w400,
                      //       color: Color(0XFF555555),
                      //     ),
                      //     children: <TextSpan>[
                      //       TextSpan(
                      //         text: value.hideEmail(),
                      //         style: TextStyle(
                      //           fontSize: 14,
                      //           fontWeight: FontWeight.w700,
                      //           color: AppColors.blackBlue,
                      //         ),
                      //       ),
                      //     ],
                      //   ),
                      // );
                    },

                    ),
                    hSizedBox2,
                    Pinput(
                      controller: otpController,
                      length: 4,
                      defaultPinTheme: defaultPinTheme,
                      focusedPinTheme: focusedPinTheme,
                      submittedPinTheme: submittedPinTheme,
                      showCursor: true,
                    ),
                    hSizedBox3,
                    BahamasTextWidget(
                      text: "Didn’t receive OTP?",
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        BahamasButton(

                          buttonColor: AppColors.transparent,
                          onTap: () async {
                            await authProvider.resendOTP();
                          },
                          buttonText: "Resend code",
                          textSize: 16,
                          textColor: AppColors.black, height: null,
                        ),
                        SizedBox(width: 10,),
                        BahamasTextWidget(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.secondary,
                            text:  "${authProvider.isTimerVisible ? authProvider.getSendOTPCount() : ''}",

                        )
                      ],
                    ),
                    hSizedBox2,
                    otpProvider.isLoading ? Center(child: CircularProgressIndicator(),):BahamasButton(
                      height: 60,
                      radius: BorderRadius.circular(98),
                      width: MediaQuery.of(context).size.width,
                      onTap: () {
                        if(otpController.length == 4){
                          otpProvider.verifyOtp(otpController.text);
                        }
else {
  Utils.snackBar("Please Enter Valid Otp", context);
                        }

                      },
                      buttonText: "Verify",
                    ),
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
