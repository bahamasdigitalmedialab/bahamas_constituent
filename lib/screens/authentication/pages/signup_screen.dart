import 'dart:developer';
import 'package:bahamas_constituent/screens/authentication/provider/otp_provider.dart';
import 'package:flutter/gestures.dart';
import '../../../comman/contituency/consituency_provider.dart';
import '../../../components/bahamas_dropdown.dart';
import '../../../utils/app_imports.dart';
import '../provider/authentication_provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}
class _SignupScreenState extends State<SignupScreen> {
  final signupFormKey = GlobalKey<FormState>();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
final constituency = Provider.of<ConstituencyProvider>(context,listen: false);
// final country = Provider.of<CountryProvider>(context,listen: false);
      constituency.fetchConstituencies(context);
      constituency.fetchCountries(context);
      constituency.fetchStatesByCountry();
      sp?.putString(LocalConfig.selectCountry, "17");
      sp?.putString(LocalConfig.selectState, "");
// country.fetchCountries(context);
// context.read<ConstituencyProvider>().fetchConstituencies(context);
// context.read<CountryProvider>().fetchCountries(context);
    },);
  }

@override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
  final provider = Provider.of<AuthenticationProvider>(context, listen: false);
  final provider2 = Provider.of<ConstituencyProvider>(context, listen: false);
  // provider.clearController();
  provider2.fetchStatesByCountry();

    super.didChangeDependencies();
  }



  final Map<String, RegExp> postalCodeRegex = {
    '233': RegExp(r'^\d{5}(-\d{4})?$'), // 12345 or 12345-6789
    'US': RegExp(r'^\d{5}(-\d{4})?$'), // 12345 or 12345-6789
    'IN': RegExp(r'^\d{6}$'), // 6-digit Indian PIN code
    '101': RegExp(r'^\d{6}$'), // 6-digit Indian PIN code
    'CA': RegExp(r'^[A-Za-z]\d[A-Za-z][ -]?\d[A-Za-z]\d$'), // Canadian postal code
    '39': RegExp(r'^[A-Za-z]\d[A-Za-z][ -]?\d[A-Za-z]\d$'), // Canadian postal code
    'UK': RegExp(r'^[A-Za-z]{1,2}\d[A-Za-z\d]?\s?\d[A-Za-z]{2}$'), // UK postcode
    '232': RegExp(r'^[A-Za-z]{1,2}\d[A-Za-z\d]?\s?\d[A-Za-z]{2}$'), // UK postcode
    'DE': RegExp(r'^\d{5}$'), // Germany
    '82': RegExp(r'^\d{5}$'), // Germany
    'FR': RegExp(r'^\d{5}$'), // France
    '75': RegExp(r'^\d{5}$'), // France
    'AU': RegExp(r'^\d{4}$'), // Australia
    '14': RegExp(r'^\d{4}$'), // Australia
    'JP': RegExp(r'^\d{3}-\d{4}$'), // Japan
    '109': RegExp(r'^\d{3}-\d{4}$'), // Japan
    'BR': RegExp(r'^\d{5}-\d{3}$'), // Brazil
    '31': RegExp(r'^\d{5}-\d{3}$'), // Brazil
    'ZA': RegExp(r'^\d{4}$'), // South Africa
    '204': RegExp(r'^\d{4}$'), // South Africa
    // Add more countries as needed
  };
  String? validatePostalCode(String value, String countryCode) {
    final trimmedValue = value.trim();
    if (trimmedValue.length < 3) {
      return 'Postal code must be at least 3 characters';
    }
    // ❌ Disallow multiple zeros like "000000", "0000", etc.
    if (RegExp(r'^0+$').hasMatch(trimmedValue)) {
      return 'Invalid Postal Code';
      // return 'Invalid Postal code cannot be all zeros';
    }
    final pattern = postalCodeRegex[countryCode.toUpperCase()];
    if (pattern == null) {
      return null ;
      // 'No validation available for this country';
    }
    if (!pattern.hasMatch(value.trim())) {
      return 'Invalid postal Code';
    }
    return null;
  }
  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        // final provider = Provider.of<AuthenticationProvider>(context, listen: false);
        // provider.clearController();
      },
      child: Scaffold(
        body: Consumer2<AuthenticationProvider, ConstituencyProvider>(
            builder: (context, authProvider,consituency, _) {
              // final bool isLoading = consituency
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
                        validator: (val) {
                          if ((val ?? "").isEmpty) {
                            return "Please enter your email";
                          }
                          if (!RegExp(
                              r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
                              .hasMatch(val!)) {
                            return "Please enter a valid email";
                          }
                          return null;
                        },
                        controller: authProvider.emailController,
                      ),
                      // Password
                      BahamasTextFormField(
                        label: "Address",
                        hintText: "Enter Address",
                        validator: (val) {
                          if ((val ?? "").isEmpty) {
                            return "Please enter your Address";
                          }
                          return null;
                        },
                        // inputFormatters: [LengthLimitingTextInputFormatter(25)],
                      ),

                   if(consituency.constituencyNames.isNotEmpty)
                      BahamasDropDown(
                      items: consituency.constituencyNames ?? [],
                      hintText: "Select Constituency",
                      initialItem: null,
                      label: Text("Constituency",style: TextStyle(fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blackBlue,),),
                      onChanged: (value) {
                        log("Selected Constituency: $value");
                        final selected = consituency.constituencies
                            .firstWhere((c) => c.name == value);
                        // authProvider.setConstituencyId(selected.id);
                        sp?.putString(LocalConfig.selectConstituency, selected.id);
                        log("Selected ID: ${selected.id}");
                      },
                    ),
                      if(consituency.countriesNames.isNotEmpty)
                      BahamasDropDown(
                      items: consituency.countriesNames ?? [],
                      isSearch: true,
                      hintText: "Select Country",
                      initialItem: "The Bahamas",
                      label: Text("Select Country",style: TextStyle(fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blackBlue,),),
                          onChanged: (value) async {
                            log("Dropdown changed: $value");
                            final selected = consituency.countries.firstWhere((c) => c.name == value);
                            sp?.putString(LocalConfig.selectCountry, selected.id.toString());
                            consituency.setCountryId(selected.id);
                            log("Calling fetchStatesByCountry with ID: ${selected.id}");
                           await consituency.fetchStatesByCountry();

                            // setState(() {
                            // });

                          },

                        // onChanged: (value) async {
                      //   // final constProvider = Provider.of<ConstituencyProvider>(context, listen: false);
                      //   print("Selected City: $value");
                      //   final selected = consituency.countries
                      //       .firstWhere((c) => c.name == value);
                      //   // await consituency.setCountryId(selected.id);
                      //   sp?.putString(LocalConfig.selectCountry, selected.id.toString());
                      //   // await consituency.fetchStatesByCountry();
                      //   print("Selected City ID: ${selected.id}");
                      //    consituency.setCountryId(selected.id);
                      //    consituency.fetchStatesByCountry();
                      //   // return constProvider.fetchStatesByCountry();
                      // },
                    ),
                      if(consituency.states.isNotEmpty)
                      Consumer<ConstituencyProvider>(
                        builder: (context, constProvider, child) {
                          return BahamasDropDown(
                          items: consituency.statesName ?? [],
                          hintText: "Select States",
                            initialItem: null,
                            // initialItem: consituency.statesName[0],
                            isSearch: true,
                          label: Text("Select State",style: TextStyle(    fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.blackBlue,),),
                          onChanged: (value) {
                            log("Selected Country: $value");
                            final selected = consituency.states
                                .firstWhere((c) => c.name == value);
                            sp?.putString(LocalConfig.selectState, selected.id.toString());
                            consituency.setStateId(selected.id);
                            log("Selected ID: ${selected.id}");
                          },
                          );
                        }
                      ) ,


                    //   BahamasDropDown(
                    //   items: consituency.constituencyNames,
                    //   hintText: "Select Pin Code",
                    //   label: Text("Pin Code",style: TextStyle(    fontSize: 14,
                    //     fontWeight: FontWeight.w600,
                    //     color: AppColors.blackBlue,),),
                    //
                    //   onChanged: (value) {
                    //     print("Selected Pin Code: $value");
                    //     final selected = consituency.constituencies
                    //         .firstWhere((c) => c.name == value);
                    //     // sp?.putString(LocalConfig.selectConstituency, selected.id);
                    //     print("Selected Pin Code: ${selected.id}");
                    //   },
                    // ),
                      sp?.getString(LocalConfig.selectCountry) == "17" ? SizedBox.shrink():
                      BahamasTextFormField(
                        controller: authProvider.pinCodeController,
                        autoValidateMode: AutovalidateMode.disabled,
                        validator: (value) => validatePostalCode(value ?? '', sp?.getString(LocalConfig.selectCountry)), // dynamic country code
                        label: "Pin Code ",
                        hintText: "Enter Pin code ",
                        inputFormatters: [LengthLimitingTextInputFormatter(25), FilteringTextInputFormatter.digitsOnly],
                        // inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        // suffixIcon: Icon(Icons.keyboard_arrow_down),
                        keyboardType: TextInputType.number,
                      ),
                      BahamasTextFormField(
                        label: "Enter Password",
                        hintText: "Enter your password",
                        inputFormatters: [LengthLimitingTextInputFormatter(25), FilteringTextInputFormatter.deny(" ")],

                        prefixIcon: Container(
                          padding: EdgeInsets.symmetric(vertical: 14),
                          height: 40,
                          child: Image.asset(
                            AppAssets.lockIcon,
                            height: 20,
                            fit: BoxFit.contain,
                          ),
                        ),
                        validator: (value) {
                          // RegExp regex =
                          // RegExp(r'^(?=.*?[A-Z])(?=.*?[0-9])(?=.*?[a-z]).{8,}$');
                          // RegExp regex =RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*[\W_]).{8,}$');
                          final regex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$%\^&\*])[A-Za-z\d!@#\$%\^&\*]{8,}$');

                          if (value!.isEmpty) {
                            return 'Please enter password';
                          } else {
                            if (!regex.hasMatch(value)) {
                              return 'Enter valid password [password Must Contain AtLeast 1 UpperCase, 1 Lower Case,1 Number, 1 Special Case And Minimum 8 Character]';
                            } else {
                              return null;
                            }
                          }
                        },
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
                        validator: (value) {
                          if(value!.isEmpty){
                            return "Please Enter Your Confirm Password";
                          }
                          return null;
                        },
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
                          // BahamasButton(onTap: () {
                          //   // authProvider.uploadImagePath == null;
                          //   // authProvider.uploadImagePath?.path == "";
                          //   // authProvider.uploadImagePath?.path == null;
                          //   // authProvider.clearUploading();
                          //   // setState(() {});
                          // } , buttonText: "Clear Path"),
                          authProvider.uploadImagePath != null ?Align(
                            alignment : Alignment.centerLeft,
                            child: SizedBox(
                              height: 150.h,
                              // width: 300.h,
                              child: authProvider.uploadImagePath != null
                                  ? Image.file(File(authProvider.uploadImagePath!.path), fit: BoxFit.contain,)
                                  : Icon(
                                Icons.file_upload_outlined,
                                color: AppColors.white,
                              ),
                            ),
                          ) : SizedBox.shrink(),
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
                            child: InkWell(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      contentPadding: EdgeInsets.symmetric(horizontal: 15..w,vertical: 30.h),
                                      backgroundColor: AppColors.white,
                                      content: SizedBox(
                                          height: 130.h,
                                          child:Column(
                                            children: [
                                              InkWell(
                                                onTap: (){
                                                  authProvider.pickImage(ImageSource.camera);
                                                  // controller.getImageCamera(context);
                                                  Navigator.pop(context);
                                                },
                                                child: Container(
                                                  height: 55.h,
                                                  width: double.infinity,
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(10.r),
                                                      color:   AppColors.primary ,
                                                      border: Border.all(color: AppColors.grey)),
                                                  child: Center(
                                                    child: BahamasTextWidget(text: "Camera", fontSize: 15.sp,
                                                        fontWeight: FontWeight.w700, color:   AppColors.white),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height: 20.h),
                                              InkWell(
                                                onTap: (){
                                                  authProvider.pickImage(ImageSource.gallery);

                                                  // controller.getImageGallery(context);
                                                  Navigator.pop(context);

                                                },
                                                child: Container(
                                                  height: 55.h,
                                                  width: double.infinity,
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(10.r),
                                                      color:   AppColors.primary , border: Border.all(color: AppColors.grey)),
                                                  child: Center(
                                                    child: BahamasTextWidget(text: "Gallery", fontSize: 15.sp, fontWeight: FontWeight.w700, color:  AppColors.white ),
                                                  ),
                                                ),
                                              )
                                            ],
                                          )
                                      ),
                                    );
                                  },
                                );
                                // final
                                // au.pickImage(ImageSource.gallery);
                              },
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
                                final constituencyId = sp?.getString(LocalConfig.selectConstituency);
                                final country = sp?.getString(LocalConfig.selectCountry);
                                final state = sp?.getString(LocalConfig.selectState);
                                if(signupFormKey.currentState?.validate() ?? false){
                                  log("clicked $constituencyId $country $state");
                                  if (authProvider.passwordController.text != authProvider.confirmPasswordController.text) {
                                    Utils.snackBar("Password and Confirm Password Do Not Match", context);
                                    return;
                                    return;
                                  }
                                  else if(constituencyId == null){
                                    Utils.snackBar("Please Select Your Constituency", context);

                                  }
                                  else if(country == null){
                                    Utils.snackBar("Please Select Your Country", context);

                                  }
                                  else if(state == null){
                                    Utils.snackBar("Please Select Your State", context);

                                  }

                                  else if (!isEmailValid(authProvider.emailController.text)){
                                    Utils.snackBar("Please Enter A Valid Email", context);
                                    return;
                                  }
                                 //  else if (authProvider.emailController.text.isEmpty) {
                                 //    Utils.snackBar("Please Enter Your Email", context);
                                 //
                                 //    return;
                                 //  }
                                 else if(authProvider.uploadImageUrl.isEmpty){
                                    Utils.toastMessage("Please Upload Government Id");

                                  }

                                  else if( authProvider.tcPP == false){
                                    Utils.toastMessage("Please Check Term & Policy");
                                  }
                                  else {
                                    authProvider.updateIsRegister(false);
                                    authProvider.sendOtp('SignUp').then((_) {
                                      Navigator.popAndPushNamed(
                                          context,
                                          AppRoutes.otpVerification,
                                          arguments: {
                                            "email": authProvider.emailController.text,
                                            "useFor": "SignUp"
                                          }
                                      );
                                    },);
                                    // authProvider.sendOtp("SignUp");
                                  }
                                }


                                // else if (authProvider.isTermsConditionsChecked==false  ) {
                                //   Utils.snackBar("Please Check Term & Conditions", context);
                                //
                                //   Utils.snackBar("All Good", context);
                                //   otpProvider.sendOtp().then((value) {
                                //     Navigator.pushNamed(
                                //         context, AppRoutes.otpVerification);
                                //   },);
                                //
                                // }


                              },
                              buttonText: "Continue",
                            );
                          },


                          ),
                          // hSizedBox2,
                          // Center(
                          //   child: InkWell(
                          //     child: BahamasTextWidget(
                          //       text: "Continue as Guest",
                          //       decoration: TextDecoration.underline,
                          //     ),
                          //   ),
                          // ),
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
      ),
    );
  }
}
