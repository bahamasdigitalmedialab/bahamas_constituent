import 'package:bahamas_constituent/screens/splash/provider/splash_provider.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';
import 'package:flutter/material.dart';
import '../../small-widgets/app_assets.dart';
import '../onBoarding/onBoarding.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<Splash> {
  @override
  void initState(){
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<SplashProvider>().navigateToMainScreen(context);
    });
    // Future.delayed(const Duration(seconds: 5), () {
    //   Navigator.pushReplacement(
    //     context,
    //     MaterialPageRoute(builder: (context) => const OnBoarding()),
    //   );
    // });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(backgroundColor: Color(0XFF00778B),radius: 70,
              child: Image.asset(
                AppAssets.logoWhite,
                width: screenWidth * 0.2,
                height: screenHeight * 0.2,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}