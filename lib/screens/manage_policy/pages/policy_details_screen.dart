import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../components/Common_appbar.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../small-widgets/app_assets.dart';
import '../../../small-widgets/app_colors.dart';
import '../../../small-widgets/app_date_time_formatter.dart';
import '../provider/policy_provider.dart';

class PolicyDetailsScreen extends StatefulWidget {
  final String policyId;
  const PolicyDetailsScreen({super.key, required this.policyId});

  @override
  State<PolicyDetailsScreen> createState() => _PolicyDetailsScreenState();
}

class _PolicyDetailsScreenState extends State<PolicyDetailsScreen> {
  List categoryList = ["News", "Article", "Policy", "Privacy"];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final provider = Provider.of<PolicyProvider>(context, listen: false);
      provider.fetchPolicyDetail(widget.policyId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PolicyProvider>(context, listen: false);

    return Scaffold(
      appBar: CommonAppbar(title: 'Policy details'),
      body: SingleChildScrollView(
        child: RefreshIndicator(
          onRefresh: () => provider.fetchPolicyDetail(widget.policyId),
          child: Consumer<PolicyProvider>(
            builder: (context, policyProvider, child) {
              final policydata = policyProvider.policyDetails;
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                child:
                    policyProvider.isLoading
                        ? SizedBox(
                          height: MediaQuery.of(context).size.height * 0.8,
                          child: Center(child: CircularProgressIndicator()),
                        )
                        : Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                BahamasTextWidget(
                                  text: policydata?.title ?? "",
                                  color: AppColors.blackBlue,
                                  overflow: TextOverflow.ellipsis,

                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                                // Container(
                                //   padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
                                //   decoration: BoxDecoration(color: policydata?.status == "Published" ? AppColors.green : AppColors.brown, borderRadius: BorderRadius.circular(28.r)),
                                //   child: Center(
                                //     child: BahamasTextWidget(text:policydata?.status ?? "", color: AppColors.white, fontSize: 10.sp, fontWeight: FontWeight.w700),
                                //   ),
                                // ),
                              ],
                            ),
                            SizedBox(height: 15.h),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 15.w,
                                vertical: 20.h,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primaryLight,
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(
                                          35.r,
                                        ),
                                        child: CachedNetworkImage(
                                          imageUrl:
                                              policydata?.userId.image ?? "",
                                          placeholder:
                                              (context, url) => Container(
                                                height: 35.w,
                                                width: 35.w,
                                                color: Color(0xffEAF7FB),
                                                child: Icon(
                                                  Icons.person,
                                                  size: 35.w,
                                                  color: AppColors.primary,
                                                ),
                                              ),
                                          errorWidget:
                                              (context, url, error) =>
                                                  Container(
                                                    height: 35.w,
                                                    width: 35.w,
                                                    color: Color(0xffEAF7FB),
                                                    child: Icon(
                                                      Icons.person,
                                                      size: 35.w,
                                                      color: AppColors.primary,
                                                    ),
                                                  ),

                                          // errorBuilder: (context, error, stackTrace) => Icon(Icons.error_outline_outlined),
                                          fit: BoxFit.cover,
                                          width: 35.w,
                                          height: 35.w,
                                        ),
                                      ),
                                      SizedBox(width: 10.w),
                                      BahamasTextWidget(
                                        text:policydata?.userId.name ??
                                            "Not Found",
                                        color: AppColors.blackBlue,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w600,
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: null,
                                      ),
                                      Spacer(),
                                      BahamasTextWidget(
                                        text:
                                            policydata
                                                ?.userId
                                                .constituencyName ??
                                            "",
                                        color: AppColors.grey,
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      // Align(
                                      //     alignment: Alignment.centerRight,
                                      //     child: BahamasTextWidget(text: policydata?.constituencyId ?? ""))
                                    ],
                                  ),
                                  SizedBox(height: 20.h),
                                  BahamasTextWidget(
                                    text: "Policy Description",
                                    color: AppColors.blackBlue,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  BahamasTextWidget(
                                    text: policydata?.description ?? "",
                                    color: AppColors.grey,
                                    textAlign: TextAlign.justify,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  SizedBox(height: 20.h),
                                  BahamasTextWidget(
                                    text: "Policy Content",
                                    color: AppColors.blackBlue,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  BahamasTextWidget(
                                    text: policydata?.content ?? "",
                                    color: AppColors.grey,
                                    textAlign: TextAlign.justify,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  SizedBox(height: 20.h),
                                  BahamasTextWidget(
                                    text: "Category Tags",
                                    color: AppColors.blackBlue,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  SizedBox(height: 10.h),
                                  SizedBox(
                                    height: 27.h,
                                    child: ListView.builder(
                                      itemCount:
                                          policydata?.categoryTags.length ?? 0,
                                      shrinkWrap: true,
                                      scrollDirection: Axis.horizontal,
                                      itemBuilder: (context, index) {
                                        var categoryData =
                                            policydata?.categoryTags[index];
                                        return Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 12.w,
                                            vertical: 0,
                                          ),
                                          margin: EdgeInsets.only(right: 10.w),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              30.r,
                                            ),
                                            color: AppColors.white,
                                          ),
                                          child: Center(
                                            child: BahamasTextWidget(
                                              text: categoryData ?? "",
                                              color: AppColors.blackBlue,
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  SizedBox(height: 30.h),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      BahamasTextWidget(
                                        text: "Effective Date",
                                        color: AppColors.blackBlue,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Image.asset(
                                            AppAssets.iconCalender,
                                            width: 14.w,
                                            height: 14.w,
                                          ),
                                          SizedBox(width: 5.w),
                                          BahamasTextWidget(
                                            text: changeDateFormatDHA(
                                              policydata?.effectiveDate,
                                            ),
                                            textAlign: TextAlign.start,
                                            color: AppColors.grey,
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 20.h),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      BahamasTextWidget(
                                        text: "Last Update",
                                        color: AppColors.blackBlue,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Image.asset(
                                            AppAssets.iconCalender,
                                            width: 14.w,
                                            height: 14.w,
                                          ),
                                          SizedBox(width: 5.w),
                                          BahamasTextWidget(
                                            text: changeDateFormatUDHA(
                                              policydata?.updatedAt,
                                            ),
                                            textAlign: TextAlign.start,
                                            color: AppColors.grey,
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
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
