import 'dart:developer';

import 'package:bahamas_constituent/comman/country/country_provider.dart';
import 'package:bahamas_constituent/screens/authentication/provider/otp_provider.dart';
import 'package:bahamas_constituent/utils/utils.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../comman/contituency/consituency_provider.dart';
import '../../../components/bahamas_button.dart';
import '../../../components/bahamas_dropdown.dart';
import '../../../components/bahamas_text_field.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../components/sizes_box.dart';
import '../../../utils/others/others.dart';
import '../../../utils/routes/routes.dart';
import '../../../small-widgets/app_assets.dart';
import '../../../small-widgets/app_colors.dart';
import '../../../utils/widgets/custom_snackbar.dart';
import '../provider/authentication_provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {

final constituency = Provider.of<ConstituencyProvider>(context,listen: false);
// final country = Provider.of<CountryProvider>(context,listen: false);
constituency.fetchConstituencies(context);
constituency.fetchCountries(context);
// country.fetchCountries(context);
// context.read<ConstituencyProvider>().fetchConstituencies(context);
// context.read<CountryProvider>().fetchCountries(context);
    },);
  }
  @override
  Widget build(BuildContext context) {
    final signupFormKey = GlobalKey<FormState>();
    return Scaffold(
      body: Consumer2<AuthenticationProvider, ConstituencyProvider>(
          builder: (context, authProvider,consituency, _) {
        return consituency.isLoading ?  Center(child: CircularProgressIndicator(),): Form(
          key: signupFormKey,
          child: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  children: [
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
                      text: "Sign up",
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackBlue,
                    ),
                    hSizedBox1,
                    BahamasTextWidget(
                      text:
                      "Sign up to get started. Fill in your details for Signup",
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey,
                    ),
                    hSizedBox2,
                    // Full name
                    BahamasTextFormField(

                      label: "Full Name",
                      hintText: "Enter full name",
                      inputFormatters: [LengthLimitingTextInputFormatter(25)],
                      prefixIcon: Container(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        height: 40,
                        child: Image.asset(
                          AppAssets.userIcon,
                          height: 20,
                          fit: BoxFit.contain,
                        ),
                      ),
                      controller: authProvider.nameController,
                    ),
                    // Email
                    BahamasTextFormField(
                      label: "Email Address",
                      hintText: "Enter Email address",
                      inputFormatters: [LengthLimitingTextInputFormatter(40)],
                      prefixIcon: Container(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        height: 40,
                        child: Image.asset(
                          AppAssets.mailIcon,
                          height: 20,
                          fit: BoxFit.contain,
                        ),
                      ),
                      controller: authProvider.emailController,
                    ),
                    // Password
                    BahamasTextFormField(
                      label: "Address",
                      hintText: "Enter Address",

                      // inputFormatters: [LengthLimitingTextInputFormatter(25)],
                    ),
                    //Confirm Password
                    // Consumer<ConstituencyProvider>(builder: (context, constituencyProvider, child) {
                    //   return  BahamasDropDown(
                    //     items: constituencyProvider.constituencyNames,
                    //     hintText: "Select Constituency",
                    //     label: Text("Constituency",style: TextStyle(    fontSize: 14,
                    //       fontWeight: FontWeight.w600,
                    //       color: AppColors.blackBlue,),),
                    //
                    //     onChanged: (value) {
                    //       // Handle selected item
                    //       print("Selected Constituency: $value");
                    //       final selected = constituencyProvider.constituencies
                    //           .firstWhere((c) => c.name == value);
                    //       // sp?.putString(LocalConfig.selectConstituency, selected.id);
                    //       print("Selected ID: ${selected.id}");
                    //     },
                    //   );
                    // },),
                  BahamasDropDown(
                    items: consituency.constituencyNames,
                    hintText: "Select Constituency",
                    label: Text("Constituency",style: TextStyle(    fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackBlue,),),

                    onChanged: (value) {

                      print("Selected Constituency: $value");
                      final selected = consituency.constituencies
                          .firstWhere((c) => c.name == value);
                      authProvider.setConstituencyId(selected.id);
                      // sp?.putString(LocalConfig.selectConstituency, selected.id);
                      print("Selected ID: ${selected.id}");
                    },
                  ),
                    BahamasDropDown(
                    items: consituency.countriesNames,
                    isSearch: true,
                    hintText: "Select City",
                    label: Text("Select City",style: TextStyle(    fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackBlue,),),

                    onChanged: (value) {

                      print("Selected City: $value");
                      final selected = consituency.countries
                          .firstWhere((c) => c.name == value);
                      // sp?.putString(LocalConfig.selectConstituency, selected.id);
                      print("Selected City ID: ${selected.id}");
                    },
                  ),
                    BahamasDropDown(
                    items: consituency.countriesNames,
                    hintText: "Select Country",
                    label: Text("Select Country",style: TextStyle(    fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackBlue,),),

                    onChanged: (value) {

                      print("Selected Country: $value");
                      final selected = consituency.countries
                          .firstWhere((c) => c.name == value);
                      // sp?.putString(LocalConfig.selectConstituency, selected.id);
                      print("Selected ID: ${selected.id}");
                    },
                  ),
                    BahamasDropDown(
                    items: consituency.constituencyNames,
                    hintText: "Select Pin Code",
                    label: Text("Pin Code",style: TextStyle(    fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackBlue,),),

                    onChanged: (value) {
                      print("Selected Pin Code: $value");
                      final selected = consituency.constituencies
                          .firstWhere((c) => c.name == value);
                      // sp?.putString(LocalConfig.selectConstituency, selected.id);
                      print("Selected Pin Code: ${selected.id}");
                    },
                  ),



                    // BahamasTextFormField(
                    //   label: "Pin Code ",
                    //   hintText: "Enter Pin code ",
                    //   inputFormatters: [LengthLimitingTextInputFormatter(25)],
                    //   suffixIcon: Icon(Icons.keyboard_arrow_down),
                    // ),
                    BahamasTextFormField(
                      label: "Enter Password",
                      hintText: "Enter your password",
                      inputFormatters: [LengthLimitingTextInputFormatter(25)],
                      prefixIcon: Container(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        height: 40,
                        child: Image.asset(
                          AppAssets.lockIcon,
                          height: 20,
                          fit: BoxFit.contain,
                        ),
                      ),
                      isPassword: true,
                      obscureText: authProvider.isPasswordObscured,
                      onVisibilityIconTap: () {
                        authProvider.togglePasswordVisibility();
                      },
                      controller: authProvider.passwordController,
                    ),
                    //Confirm Password
                    BahamasTextFormField(
                      label: "Enter confirm Password",
                      hintText: "Confirm Password",
                      inputFormatters: [LengthLimitingTextInputFormatter(25)],
                      prefixIcon: Container(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        height: 40,
                        child: Image.asset(
                          AppAssets.lockIcon,
                          height: 20,
                          fit: BoxFit.contain,
                        ),
                      ),
                      isPassword: true,
                      obscureText: authProvider.isConfirmPasswordObscured,
                      onVisibilityIconTap: () {
                        authProvider.toggleConfirmPasswordVisibility();
                      },
                      controller: authProvider.confirmPasswordController,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                              right: 12, top: 6, bottom: 8),
                          child: BahamasTextWidget(
                            text: "Upload government ID",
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
                                text: "Upload Government ID",
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.blackBlue,
                              ),
                              hSizedBox1,
                              BahamasTextWidget(
                                text: "jpeg, png, pdf, doc",
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: AppColors.grey,
                              ),
                            ],
                          ),
                        ),
                        hSizedBox2,
                        Row(
                          children: [
                            Checkbox(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4.0),
                              ),
                              side: BorderSide(
                                color: AppColors.black,
                                width: 1.5,
                              ),
                              activeColor: AppColors.brightGreen,
                              value: authProvider.tcPP,
                              onChanged: (bool? value) {

                                authProvider.agreeTermsCPP();
                              },
                              materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                            ),
                            Expanded(
                              child: InkWell(
                                onTap: () {
                                  debugPrint("terms condition on tap");
                                  Navigator.pushNamed(
                                      context, AppRoutes.termsAndPoliciesScreen);
                                },
                                child: RichText(
                                    text: TextSpan(children: [
                                      TextSpan(
                                          text: "By registering you accept our ",
                                          style: GoogleFonts.montserrat(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.black,
                                              height: 1.5)),
                                      TextSpan(
                                          text: "Terms of Services",
                                          style: GoogleFonts.montserrat(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.black,
                                              height: 1.5),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () {}),
                                      TextSpan(
                                          text: " & ",
                                          style: GoogleFonts.montserrat(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.black,
                                              height: 1.5)),
                                      TextSpan(
                                          text: "Privacy Policy",
                                          style: GoogleFonts.montserrat(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.black,
                                              height: 1.5),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () {}),
                                    ])),
                              ),
                            ),
                          ],
                        ),
                        hSizedBox2,
                        Consumer<OtpProvider>(builder: (context, otpProvider, child) {
                          return otpProvider.isLoading ?Center(child: CircularProgressIndicator(),) :BahamasButton(
                            height: 60,
                            radius: BorderRadius.circular(98),
                            width: MediaQuery.of(context).size.width,
                            onTap: () {
                              authProvider.updateIsRegister(true);
                              log("clicked");
                              if (authProvider.nameController.text.isEmpty) {
                                Utils.snackBar("Please Enter Your Name", context);
                                return;
                              }

                              else if (!isEmailValid(authProvider.emailController.text)) {
                                Utils.snackBar("Please Enter A Valid Email", context);
                                return;
                              }
                              else if (authProvider.emailController.text.isEmpty) {
                                Utils.snackBar("Please Enter Your Email", context);

                                return;
                              }

                              else if (authProvider.isTermsConditionsChecked==false  ) {
                                Utils.snackBar("Please Check Term & Conditions", context);

                                Utils.snackBar("All Good", context);
                                otpProvider.sendOtp().then((value) {
                                  Navigator.pushNamed(
                                      context, AppRoutes.otpVerification);
                                },);

                              }


                            },
                            buttonText: "Continue",
                          );
                        },


                        ),
                        hSizedBox2,
                        Center(
                          child: InkWell(
                            child: BahamasTextWidget(
                              text: "Continue as Guest",
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                        hSizedBox2,
                        Center(
                          child: RichText(
                              text: TextSpan(children: [
                                TextSpan(
                                    text: "Already have an account? ",
                                    style: GoogleFonts.montserrat(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.black,
                                        height: 1.5)),
                                TextSpan(
                                    text: "Sign In",
                                    style: GoogleFonts.montserrat(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.black,
                                        height: 1.5),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        Navigator.pushNamed(
                                            context, AppRoutes.signin);
                                      }),
                              ])),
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
