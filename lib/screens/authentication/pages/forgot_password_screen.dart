import '../provider/authentication_provider.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  // void initState() {
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     final provider = Provider.of<AuthenticationProvider>(context, listen: false);
  //     provider.clearController();
  //     // provider.initTimer();
  //   });
  //   super.initState();
  // }
  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();


    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        final provider = Provider.of<AuthenticationProvider>(context, listen: false);
        formKey.currentState!.reset();
         return provider.emailController.clear();

      },
      child: Scaffold(
        body: Consumer<AuthenticationProvider>(
            builder: (context, authProvider, child) {
          return Form(
            key: formKey,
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
                        decoration: BoxDecoration(
                            shape: BoxShape.circle, color: AppColors.primary),
                        child: Image.asset(
                          AppAssets.logoWhite,
                          height: 70,
                        ),
                      ),
                      hSizedBox1,
                      BahamasTextWidget(
                        text: "Forgot Password",
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blackBlue,
                      ),
                      hSizedBox2,
                      BahamasTextWidget(
                        text:
                            "Please Enter your email address to receive a verification code",
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.grey,
                      ),
                      hSizedBox3,
                      // Email
                      BahamasTextFormField(

                        label: "Email Address",
                        hintText: "Enter Email address",
                        inputFormatters: [LengthLimitingTextInputFormatter(25)],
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
                        controller: authProvider.emailController,
                      ),

                      hSizedBox3,
                      authProvider.isLoading ? Center(child: CircularProgressIndicator(),):BahamasButton(
                        height: 60,
                        radius: BorderRadius.circular(98),
                        width: MediaQuery.of(context).size.width,
                        onTap: () {
                          final email = authProvider.emailController.text;
                          if(formKey.currentState?.validate() ?? false){
                            authProvider.updateIsRegister(false);

                            authProvider.sendOtp('ForgetPassword').then((_) {
                              Navigator.popAndPushNamed(
                                context,
                                AppRoutes.otpVerification,
                                arguments: {
                                  "email": email,
                                  "useFor": "ForgetPassword"
                                }
                              );
                            },);

                          }
                        },
                        buttonText: "Continue",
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
