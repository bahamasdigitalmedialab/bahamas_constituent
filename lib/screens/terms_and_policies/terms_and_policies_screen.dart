import 'package:flutter/material.dart';
import '../../components/Common_appbar.dart';
import '../../components/bahamas_text_widget.dart';
import '../../small-widgets/app_colors.dart';
import '../../utils/routes/routes.dart';

class TermsAndPoliciesScreen extends StatefulWidget {
  const TermsAndPoliciesScreen({super.key});

  @override
  State<TermsAndPoliciesScreen> createState() => _TermsAndPoliciesScreenState();
}

class _TermsAndPoliciesScreenState extends State<TermsAndPoliciesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: 'Terms & policies'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: Column(
          children: [
            CommonTitleAndIcon(
                text: "About Us",
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.aboutUsScreen);
                }),
            CommonTitleAndIcon(
                text: "Terms & Condition",
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.termsAndConditionScreen);
                }),
            CommonTitleAndIcon(
                text: "Privacy Policy",
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.privacyPolicyScreen);
                }),
          ],
        ),
      ),
    );
  }
}

class CommonTitleAndIcon extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  const CommonTitleAndIcon({
    super.key,
    required this.text,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 50,
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 4,
            offset: Offset(0, 0),
          ),
        ],
      ),
      margin: EdgeInsets.only(bottom: 20),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            BahamasTextWidget(
              text: text,
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.blackBlue,
            ),
            Spacer(),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 20,
              color: AppColors.black,
            )
          ],
        ),
      ),
    );
  }
}
