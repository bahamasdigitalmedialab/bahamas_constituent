import 'package:bahamas_constituent/components/Common_appbar.dart';
import 'package:bahamas_constituent/module/issues/widget/submission.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../components/bahamas_button.dart';
import '../../../components/bahamas_text_field.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../components/sizes_box.dart';
import '../../../core/routes/routes.dart';
import '../../../small-widgets/app_assets.dart';
import '../../../small-widgets/app_colors.dart';
import '../../authentication/provider/authentication_provider.dart' show AuthenticationProvider;

class ReportNewIssues extends StatefulWidget {
  const ReportNewIssues({super.key});

  @override
  State<ReportNewIssues> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<ReportNewIssues> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Report New Issues"),
      body: Consumer<AuthenticationProvider>(
          builder: (context, authProvider, child) {
            return ListView(
              children: [
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      hSizedBox1,
                      BahamasTextFormField(
                        label: "Issue Title",
                        hintText: "Enter Issue Title",
                        inputFormatters: [LengthLimitingTextInputFormatter(25)],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            right: 12, top: 6, bottom: 8),
                        child: BahamasTextWidget(
                          text: "Issue Description",
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.blackBlue,
                        ),
                      ),
                      Container(
                        width: w,
                        height: 130,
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
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              hSizedBox1,
                              BahamasTextWidget(
                                text: "Enter Issue Description",
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey.shade600,
                              ),
                            ]
                        ),
                      ),
                      BahamasTextFormField(
                        label: "Location",
                        hintText: "Enter Location",
                        inputFormatters: [LengthLimitingTextInputFormatter(25)],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                right: 12, top: 6, bottom: 8),
                            child: BahamasTextWidget(
                              text: "Upload Images",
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
                                  text: "Upload Images",
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.blackBlue,
                                ),
                                hSizedBox1,
                                BahamasTextWidget(
                                  text: "jpeg, png",
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.grey,
                                ),
                              ],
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
                                  color: Color(0XFFE07819),
                                  width: 1.5,
                                ),
                                activeColor: Color(0XFFE07819),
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
                                  },
                                  child: RichText(
                                      text: TextSpan(children: [
                                        TextSpan(
                                            text: "Post as Anonymous ",
                                            style: GoogleFonts.cairo(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400,
                                                color: AppColors.black,
                                                height: 1.5)),
                                      ])),
                                ),
                              ),
                            ],
                          ),
                          hSizedBox2,
                          BahamasButton(
                            height: 60,
                            radius: BorderRadius.circular(98),
                            width: MediaQuery.of(context).size.width,
                            onTap: () {
                              Navigator.push(context,MaterialPageRoute(builder: (context)=> SubmissionConfirmationScreen()));
                            },
                            buttonText: "Report",
                          ),
                        ],
                      )
                    ],
                  ),
                )
              ],
            );
          }),
    );
  }
}
