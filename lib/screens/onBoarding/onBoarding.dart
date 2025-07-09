import 'package:bahamas_constituent/data/services/storage/local_config.dart';
import 'package:bahamas_constituent/screens/onBoarding/provider/on_boarding_provider.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../components/bahamas_button.dart';
import '../../components/bahamas_text_widget.dart';
import '../../main.dart';
import '../../small-widgets/app_colors.dart';
import '../../utils/routes/routes.dart';
import 'models/on_boarding_model.dart';

class OnBoarding extends StatelessWidget {
  const OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.white,
        body: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 2,
                  child: Consumer<OnBoardingProvider>(
                      builder: (context, onBoardingProvider, child) {
                        return PageView.builder(
                            controller: onBoardingProvider.pageController,
                            itemCount: onBoardingProvider.onBoarding.length,
                            onPageChanged: onBoardingProvider.onPageChange,
                            itemBuilder: (context, pageIndex) {
                              OnBoardingModel onBoardingData =
                              onBoardingProvider.onBoarding[pageIndex];
                              return SingleChildScrollView(
                                scrollDirection: Axis.vertical,
                                child: Column(
                                  children: [
                                    ClipRRect(
                                      borderRadius: const BorderRadius.only(
                                        bottomLeft: Radius.circular(1000),
                                        bottomRight: Radius.circular(1000),
                                      ),
                                      child: Image.asset(
                                        onBoardingData.image,
                                        fit: BoxFit.cover,
                                        width: MediaQuery.of(context).size.width,
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 15),
                                      child: Column(
                                        children: [
                                          const SizedBox(height: 30),
                                          BahamasTextWidget(
                                            text: onBoardingData.heading ?? "",
                                            textAlign: TextAlign.center,
                                            fontSize: 28.sp,
                                            height: 1.3,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.blackBlue,
                                          ),
                                          const SizedBox(height: 10),
                                          BahamasTextWidget(
                                            text: onBoardingData.title,
                                            textAlign: TextAlign.center,
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.grey,
                                            height: 1.5,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            });
                      }),
                ),
                Container(
                  color: AppColors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      const SizedBox(height: 20),
                      Consumer<OnBoardingProvider>(
                          builder: (context, onBoardingProvider, child) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Visibility(
                                  visible: onBoardingProvider.currentPage != 2,
                                  child: Container(
                                    height: 64,
                                    padding: const EdgeInsets.symmetric(horizontal: 20),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Row(
                                      children: [
                                        IconButton(
                                          onPressed: () {
                                            onBoardingProvider.onBackClicked();
                                          },
                                          icon: const Padding(
                                            padding: EdgeInsets.only(right: 30),
                                            child: Icon(
                                              Icons.arrow_back_rounded,
                                              color: AppColors.white,
                                              size: 25,
                                            ),
                                          ),
                                        ),
                                        const BahamasTextWidget(
                                          text: "|",
                                          textAlign: TextAlign.center,
                                          fontSize: 25,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.white,
                                        ),
                                        IconButton(
                                          onPressed: () {
                                            onBoardingProvider.onNextClicked();
                                          },
                                          icon: const Padding(
                                            padding: EdgeInsets.only(left: 30),
                                            child: Icon(
                                              Icons.arrow_forward_rounded,
                                              color: AppColors.white,
                                              size: 25,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Visibility(
                                  visible: onBoardingProvider.currentPage == 2,
                                  child: BahamasButton(
                                    height: 64,
                                    radius: BorderRadius.circular(98),
                                    width: MediaQuery.of(context).size.width - 100,
                                    onTap: () {
                                      sp?.putString(LocalConfig.token, "SignIn");
                                      Navigator.pushNamed(context, AppRoutes.signup);
                                    },
                                    buttonText: "Get Started",
                                  ),
                                )
                              ],
                            );
                          }),
                      // const SizedBox(height: 40),
                       SizedBox(height: MediaQuery.of(context).padding.bottom + 5),
                    ],
                  ),
                )
              ],
            ),
            Consumer<OnBoardingProvider>(
              builder: (context, onBoardingProvider, child) {
                return Visibility(
                  visible: onBoardingProvider.currentPage != 2,
                  child: Positioned(
                    top: 45,
                    right: 20,
                    child: Container(
                      height: 35,
                      width: 69,
                      decoration: BoxDecoration(
                        color: Colors.white30,
                        borderRadius: BorderRadius.circular(25.0),
                      ),
                      child: TextButton(
                        onPressed: () {
                          sp?.putString(LocalConfig.token, "SignIn");
                          Navigator.pushNamed(context, AppRoutes.signup);
                        },
                        child: const Text(
                          "Skip",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                );
              },
            )
          ],
        ));
  }
}
