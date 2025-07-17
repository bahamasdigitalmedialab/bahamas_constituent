
import 'dart:developer';

import 'package:bahamas_constituent/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../components/bahamas_button.dart';
import '../../../components/bahamas_text_field.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../components/sizes_box.dart';
import '../../../small-widgets/app_assets.dart';
import '../../../small-widgets/app_colors.dart';
import '../provider/authentication_provider.dart';

class SetPasswordScreen extends StatefulWidget {
  String email;
  SetPasswordScreen({super.key, required this.email});

  @override
  State<SetPasswordScreen> createState() => _SetPasswordScreenState();
}

class _SetPasswordScreenState extends State<SetPasswordScreen> {
  final setPasswordFormKey = GlobalKey<FormState>();



  // @override
  // void didChangeDependencies() {
  //   // TODO: implement didChangeDependencies
  //   final provider = Provider.of<AuthenticationProvider>(context, listen: false);
  //   provider.passwordController.clear();
  //   provider.confirmPasswordController.clear();
  //   super.didChangeDependencies();
  // }
  @override
  Widget build(BuildContext context) {
    return PopScope(

      onPopInvokedWithResult: (didPop, result) {
        // final provider = Provider.of<AuthenticationProvider>(context, listen: false);
        // provider.passwordController.clear();
        // return provider.confirmPasswordController.clear();
      },
      child: Scaffold(
        body: Consumer<AuthenticationProvider>(
            builder: (context, authProvider, child) {
              return Form(
                key: setPasswordFormKey,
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
                          hSizedBox2,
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
                            text: authProvider.isRegister
                                ? "Set Password"
                                : "Reset Password",
                            fontSize: 30,
                            fontWeight: FontWeight.w600,
                            color: AppColors.blackBlue,
                          ),
                          hSizedBox2,
                          BahamasTextWidget(
                            text:
                            "Your password must be unique and include at least 1 Upper Case, 1 Lower Case, 1 Number, 1 special characters And Minimum 8 Character",
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.grey,
                          ),
                          hSizedBox2,

                          // Password
                          BahamasTextFormField(
                            validator: (value) {
                              // RegExp regex =
                              // RegExp(r'^(?=.*?[A-Z])(?=.*?[0-9])(?=.*?[a-z]).{8,}$');
                              // RegExp regex =RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*[\W_]).{8,}$');
                              final regex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$%\^&\*])[A-Za-z\d!@#\$%\^&\*]{8,}$');

                              if (value!.isEmpty) {
                                return 'Please enter password';
                              } else {
                                if (!regex.hasMatch(value)) {
                                  return 'Enter valid password [password Must Contain AtLeast 1 UpperCase, 1 Number, 1 Lower Case And Minimum 8 Character]';
                                } else {
                                  return null;
                                }
                              }
                            },
                            label: "Enter Password",
                            hintText: "Enter your password",
                            inputFormatters: [LengthLimitingTextInputFormatter(15)],
                            isPassword: true,
                            obscureText: authProvider.isPasswordObscured,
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
                            controller: authProvider.passwordController,
                          ),
                          // Re-Password
                          BahamasTextFormField(
                            label: "Re-enter Password",
                            hintText: "Re-enter your password",
                            inputFormatters: [LengthLimitingTextInputFormatter(15)],
                            isPassword: true,
                           validator: (value) {
                             if(value!.isEmpty){
                               return "Please Enter Your Confirm Password";
                             }
                             return null;
                           },
                            obscureText: authProvider.isConfirmPasswordObscured,
                            onVisibilityIconTap: () {
                              authProvider.toggleConfirmPasswordVisibility();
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
                            controller: authProvider.confirmPasswordController,
                          ),
                          hSizedBox2,
                       authProvider.isButtonLoading ? Center(child: CircularProgressIndicator(),): BahamasButton(
                          height: 60,
                          radius: BorderRadius.circular(98),
                          width: MediaQuery.of(context).size.width,
                          onTap: () {
                            log(authProvider.passwordController.text);
                            log(authProvider.confirmPasswordController.text);
                            if(setPasswordFormKey.currentState?.validate() ?? false){
                              if(authProvider.passwordController.text.trim() == authProvider.confirmPasswordController.text.trim()){
                                log("use for ${authProvider.userForValue} and classed set password");
                                authProvider.setPassword(widget.email);
                                // if (authProvider.isRegister) {
                                //   // authProvider.signUp(context);
                                // } else {
                                //   log("use for ${authProvider.userForValue} and classed set password");
                                //   authProvider.setPassword(widget.email);
                                //   // showDialog(
                                //   //   context: context,
                                //   //   barrierDismissible: false,
                                //   //   builder: (context) => BahamasModal(
                                //   //     imageUrl: AppAssets.doneReset,
                                //   //     title: 'Successfully Changed',
                                //   //     message: 'Your password has been successfully changed!',
                                //   //     buttonText: 'Back to Login',
                                //   //     onButtonPressed: () {
                                //   //       Navigator.push(context,MaterialPageRoute(builder: (context)=> SigninScreen()));
                                //   //     },
                                //   //   ),
                                //   // );
                                // }
                              }
                              else{
                                Utils.toastMessage("Password and Confirm Password Don't Match");
                              }
                            }
                          },
                          buttonText: authProvider.isRegister ? "Set Password" : "Continue",
                        ),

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