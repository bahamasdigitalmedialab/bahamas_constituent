import 'dart:developer';

import 'package:bahamas_constituent/screens/change_password/provider/change_password_provider.dart' show ChangePasswordProvider;
import 'package:bahamas_constituent/utils/app_imports.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();

  // @override
  // void didChangeDependencies() {
  //   // TODO: implement didChangeDependencies
  //   final provider= Provider.of<ChangePasswordProvider>(context, listen: false);
  //   provider.clearControllers();
  //   super.didChangeDependencies();
  // }
  final provider= Provider.of<ChangePasswordProvider>(NavigatorService.navigatorKey.currentContext!, listen: false);

  @override
  void dispose() {
    provider.clearControllers();
    super.dispose();
    // TODO: implement dispose
  }
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: CommonAppbar(title: "Change Password"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Consumer<ChangePasswordProvider>(
            builder: (BuildContext context, controller, Widget? child) {
              return Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    BahamasTextFormField(
                      label: "Current Password",
                      hintText: "Current Password",
                      //  inputFormatters: [LengthLimitingTextInputFormatter(15)],
                      isPassword: true,
                      validator: (val) {
                        if ((val ?? "").isEmpty) {
                          return "Please enter your Password";
                        }

                        return null;
                      },
                      obscureText: controller.isCurrentPassStatus,
                      onVisibilityIconTap: () {
                        controller.changeCurrentPassStatus();
                      },
                      controller: controller.oldPasswordController,
                    ),
                    BahamasTextFormField(
                      label: "New Password",
                      hintText: "New Password",
                      //  inputFormatters: [LengthLimitingTextInputFormatter(15)],
                      isPassword: true,
                      validator: (value) {
                        // RegExp regex =
                        // RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z]).{8,}$');
                        // RegExp regex =
                        //     RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*[\W_]).{8,}$');
                        RegExp regex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$%\^&\*])[A-Za-z\d!@#\$%\^&\*]{8,}$');

                        if (value!.isEmpty) {
                          return 'Please enter password';
                        } else {
                          if (!regex.hasMatch(value)) {
                            return 'Enter valid password [ password Must Contain 1 UpperCase, 1 Lower Case,1 Number, 1 Special Character And Minimum 8 Character ]';
                          } else {
                            return null;
                          }
                        }
                      },
                      // isValidator: false,
                      obscureText: controller.isNewPassStatus,
                      onVisibilityIconTap: () {
                        controller.changeNewPassStatus();
                      },
                      controller: controller.newPasswordContoller,
                    ),
                    BahamasTextFormField(
                      label: "Re-Enter New Password",
                      hintText: "Re-Enter Password",

                      validator: (val) {
                        if ((val ?? "").isEmpty) {
                          return "Please Re-Enter your New Password";
                        }
                        return null;
                      },
                      //  inputFormatters: [LengthLimitingTextInputFormatter(15)],
                      isPassword: true,
                      // isValidator: false,
                      obscureText: controller.isReEnterNewPassStatus,
                      onVisibilityIconTap: () {
                        controller.changeReEnterNewPassStatus();
                      },
                      controller: controller.reEnterNewPassController,
                    ),
                    SizedBox(height: 30.h),
                    controller.isLoading ? Center(child: CircularProgressIndicator(),):BahamasButton(
                        textStyle: GoogleFonts.montserrat(
                          color: AppColors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 16.sp,
                        ),
                        radius: BorderRadius.circular(100.r),
                        onTap: () {

                          log("change Password clicked");

                          // if(controller.oldPasswordController.text.trim().isEmpty) {
                          //   Utils.toastMessage("Enter Your Current Password");
                          // }


                          if(_formKey.currentState!.validate()){

                            if(controller.newPasswordContoller.text.trim() != controller.reEnterNewPassController.text.trim()){
                              Utils.toastMessage("Re-enter password not match new password");
                            }else{
                              controller.changePassword();}
                          }
                        },
                        buttonText: 'Update Password')
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

