
import 'dart:developer';

import 'package:bahamas_constituent/screens/authentication/provider/sigin_provider.dart';
import 'package:bahamas_constituent/screens/my_profile/provider/my_profile_provider.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../components/bahamas_button.dart';
import '../../../components/bahamas_text_field.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../components/sizes_box.dart';
import '../../../data/services/storage/local_config.dart';
import '../../../main.dart';
import '../../../utils/routes/routes.dart';
import '../../../small-widgets/app_assets.dart';
import '../../../small-widgets/app_colors.dart';
import '../provider/authentication_provider.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final signinFormKey = GlobalKey<FormState>();
  @override
  void dispose() {
    // TODO: implement dispose

    super.dispose();
    final provider = Provider.of<LoginProvider>(context, listen: false);
    provider.cleanLoginCred();
  }
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final loginProvider = context.read<LoginProvider>();
      // final bool? isremember = sp?.getBool(LocalConfig.isRememberMeChecked);
      // if (isremember ?? false) {
        // final email = sp?.getString(LocalConfig.rememberEmail);
        // final password = sp?.getString(LocalConfig.rememberPassword);
        // log("is remember me check in sign in screen init $isremember $email $password");
        // loginProvider.emailController.text = email;
        // loginProvider.passwordController.text = password ?? "";
        // if (email != null && email.isNotEmpty) {
        //   WidgetsBinding.instance.addPostFrameCallback((_) {
        //   });
        // }
      // }
    },);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final isRemember = sp?.getBool(LocalConfig.isRememberMeChecked);
    final token = sp?.getString(LocalConfig.token);

    final loginProvider = context.watch<LoginProvider>();
    return Scaffold(
      body: Consumer<AuthenticationProvider>(
          builder: (context, authProvider, child) {
        return Form(

          autovalidateMode: AutovalidateMode.disabled,

          key: signinFormKey,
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
                      text: "Sign In",
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackBlue,
                    ),
                    hSizedBox2,
                    BahamasTextWidget(
                      text:
                          "Get ready to unlock a world of possibilities, Sign in to your account now",
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey,
                    ),
                    hSizedBox2,
                    // Email
                    BahamasTextFormField(
                      autoValidateMode: AutovalidateMode.disabled,
                      label: "Email Address",
                      hintText: "Enter Email address",
                      inputFormatters: [LengthLimitingTextInputFormatter(40)],
                      controller: loginProvider.emailController,
                      keyboardType: TextInputType.emailAddress,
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
                      prefixIcon: Container(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        height: 40,
                        child: Image.asset(
                          AppAssets.mailIcon,
                          height: 20,
                          fit: BoxFit.contain,
                        ),
                      ),

                    ),
                    // Password
                    BahamasTextFormField(
                      autoValidateMode: AutovalidateMode.disabled,
                      label: "Enter Password",
                      hintText: "Enter your password",
                      inputFormatters: [LengthLimitingTextInputFormatter(25)],
                      isPassword: true,
                      obscureText: authProvider.isPasswordObscured,
                      controller: loginProvider.passwordController,
validator:  (value) {
  if ((value ?? "").isEmpty) {
    return "Please enter your Password";
  }
  return null;
},
                      onVisibilityIconTap: () {
                        authProvider.togglePasswordVisibility();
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
                    ),
                    hSizedBox,
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Checkbox(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4.0),
                                ),
                                side: BorderSide(
                                  color: AppColors.black,
                                  width: 1.5,
                                ),
                                activeColor: AppColors.primary,
                                value: sp?.getBool(
                                    LocalConfig.isRememberMeChecked) ??
                                    false,
                                onChanged: (bool? value) {
                                  loginProvider.toggleRememberMe(value!);
                                  log(sp!
                                      .getBool(
                                      LocalConfig.isRememberMeChecked)
                                      .toString());
                                  // authProvider.agreeTermsCPP();
                                },
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                              ),
                              BahamasTextWidget(
                                text: "Remember me",
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.forgotPassword,
                            );
                          },
                          child: BahamasTextWidget(
                            text: "Forgot Password",
                            decoration: TextDecoration.underline,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        )
                      ],
                    ),
                    hSizedBox2,
                    Consumer<LoginProvider>(builder: (context, loginProvider, child) {
                      return  loginProvider.isLoading ? Center(child: CircularProgressIndicator(),) :BahamasButton(
                      height: 60,
                      radius: BorderRadius.circular(98),
                      width: MediaQuery.of(context).size.width,
                      onTap: () {
                        if(signinFormKey.currentState?.validate() ?? false){
                          loginProvider.login(context);
                        }
                      },
                      buttonText: "Log In",
                      );
                    },


                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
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
                        if(isRemember != false && token != "SignIn")
                        Center(
                          child: TextButton.icon(onPressed: () {
                          final myProviderProvider = Provider.of<MyProfileProvider>(context, listen: false);
                          final isRemember = sp?.getBool(LocalConfig.isRememberMeChecked);
                            myProviderProvider.validateJWT();
                          },

                            icon:Icon(Icons.fingerprint_outlined, size: 30.sp,
                            color: Colors.lightBlue,
                            ), label: BahamasTextWidget(text: "Login With BioMetric"),

                          ),
                        ),
                        Center(
                          child: RichText(
                              text: TextSpan(children: [
                            TextSpan(
                                text: "Don’t have an account? ",
                                style: GoogleFonts.montserrat(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.black,
                                    height: 1.5)),
                            TextSpan(
                                text: "Sign Up",
                                style: GoogleFonts.montserrat(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.black,
                                    height: 1.5),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.pushNamed(
                                      context,
                                      AppRoutes.signup,
                                    );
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
