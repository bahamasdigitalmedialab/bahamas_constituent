import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../components/bahamas_text_widget.dart';
import '../../../components/sizes_box.dart';
import '../../../small-widgets/app_colors.dart';

class MpTeamWidget extends StatelessWidget {
  final bool isActivated;
  final String? title;
  final String? role;
  final String? mail;
  final String? workIn;
  final String? workOut;
  const MpTeamWidget(
      {super.key,
        required this.isActivated,
        this.title,
        this.role,
        this.mail,
        // this.time,
        this.workIn,
        this.workOut

      });

  @override
  Widget build(BuildContext context) {
    final hasOfficeFour = workIn != null && workOut != null ;
    return Container(
      width: w,
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        boxShadow: [const BoxShadow(blurRadius: 4, color: AppColors.shadow)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BahamasTextWidget(
                      text: title ?? "-",
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                    BahamasTextWidget(
                      text: role ?? "-",
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: AppColors.grey,
                    ),
                  ],
                ),
              ),
            ],
          ),
          hSizedBox1,
          Container(
            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: AppColors.secondaryLight,
            ),
            child: Row(
              children: [
                Container(
                  height: 30,
                  width: 30,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.white,
                  ),
                  child: const Icon(
                    Icons.mail,
                    size: 18,
                  ),
                ),
                wSizedBox1,
                Expanded(
                  child: BahamasTextWidget(
                    textAlign: TextAlign.start,
                    text: mail ?? "-",
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          hSizedBox1,
          hasOfficeFour ?  RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: "Office Hours",
                  style: GoogleFonts.montserrat(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: AppColors.black,
                      height: 1.5),
                ),
                TextSpan(
                    text: " Time N/a",
                    style: GoogleFonts.montserrat(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: AppColors.grey,
                        height: 1.5)),
              ],
            ),
          ): SizedBox.shrink(),
        ],
      ),
    );
  }
}

