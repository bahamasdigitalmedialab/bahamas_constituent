import 'package:bahamas_constituent/components/bahamas_button.dart';
import 'package:bahamas_constituent/components/bahamas_text_widget.dart';
import 'package:bahamas_constituent/components/sizes_box.dart';
import 'package:bahamas_constituent/small-widgets/app_assets.dart';
import 'package:bahamas_constituent/small-widgets/app_colors.dart';
import 'package:flutter/material.dart';

import '../utils/routes/routes.dart';
class BahamasModal extends StatelessWidget {
  final String title;
  final String message;
  final String buttonText;
 final  bool isCloseBtn;
  final Color? topColor;
  final String? imageUrl;
  final VoidCallback? onButtonPressed;
  final Function? popFunction;

  const BahamasModal({
    super.key,
    required this.title,
    required this.message,
    required this.buttonText,
    this.onButtonPressed,
    this.popFunction,
    this.topColor,
    this.isCloseBtn = false,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult:  (didPop, result) {
      //   Navigator.pushNamedAndRemoveUntil(context, AppRoutes.signin, (route) => true,);
      // popScope;
        },

      child: Center(
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(
            width: screenWidth * 0.9,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      // onPressed: () => Navigator.pushNamedAndRemoveUntil(context, AppRoutes.signin, (route) => true,).then(
                      //
                      //       (value) => popFunction,),
                      onPressed: onButtonPressed,
                      icon: Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close,
                          color: AppColors.white,
                          size: 12,
                        ),
                      ),
                    ),
                  ) ,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      children: [
                        Transform.translate(
                          offset: const Offset(0, -15),
                          child: Center(
                            child: imageUrl != null
                                ? Image.asset(
                              // Use Image.network
                              AppAssets.doneButton,
                              height: 110,
                              width: 110,
                              fit: BoxFit.contain,
                            )
                                : const Icon(
                              Icons.check_rounded,
                              color: AppColors.white,
                              size: 70,
                            ),
                          ),
                        ),
                        BahamasTextWidget(
                          text: title,
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                        ),
                        const SizedBox(height: 8),
                        BahamasTextWidget(
                          text: message,
                          fontSize: 16,
                          color: AppColors.grey,
                          fontWeight: FontWeight.w400,
                        ),
                        const SizedBox(height: 24),
                        BahamasButton(
                          radius: BorderRadius.circular(98),
                          onTap: onButtonPressed ??
                                  () => Navigator.of(context).pop(),
                          buttonText: buttonText, width: null, height: null,
                        ),
                        hSizedBox2,
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

