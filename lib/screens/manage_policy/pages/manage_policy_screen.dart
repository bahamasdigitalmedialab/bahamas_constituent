import 'package:bahamas_constituent/screens/manage_policy/provider/policy_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../utils/app_imports.dart';

class ManagePolicyScreen extends StatefulWidget {
  const ManagePolicyScreen({super.key});

  @override
  State<ManagePolicyScreen> createState() => _ManagePolicyScreenState();
}

class _ManagePolicyScreenState extends State<ManagePolicyScreen> {
  void _showFullImage(BuildContext context, String imageUrl) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Container(

          padding: EdgeInsets.all(8),
          child: InteractiveViewer(
            minScale: 0.1,
            maxScale: 4.0,
            child: Image.network(
              imageUrl,
              fit: BoxFit.contain,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(
                  child: CircularProgressIndicator(),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Center(child: Text("Failed to load image"));
              },
            ),
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((_) {
final provider = Provider.of<PolicyProvider>(context, listen: false);
provider.fetchPolicyList();

    },);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: CommonAppbar(
          title: "Policies",
          // actions: Padding(
          //   padding: EdgeInsets.only(right: screenWidth * 0.04),
          //   child: CircleAvatar(backgroundColor: Color(0XFF00778B),
          //     child: Image.asset(
          //       AppAssets.filterIcon,
          //       width: screenWidth * 0.2,
          //       height: screenHeight * 0.023,
          //     ),
          //   ),
          // ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),

          child: Consumer<PolicyProvider>(
            builder: (context, policyProvider, child) {
              final policyList = policyProvider.policyList?.docs ?? [];
              return policyProvider.isLoading ? SizedBox(
                  height: MediaQuery.of(context).size.height * 0.75,
                  child: Center(child: CircularProgressIndicator(),)) : RefreshIndicator(
                onRefresh: () => policyProvider.fetchPolicyList(),
                child: ListView(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    if(policyList.isEmpty)

                    SizedBox(
                        height: MediaQuery.of(context).size.height * 0.75,

                        child: Center(child: BahamasTextWidget(text: "No Policy Found"))),
                    if(policyList.isNotEmpty)

                            ListView.builder(
                              scrollDirection: Axis.vertical,
                              shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: policyList.length ?? 0,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      final policyDetail = policyList[index];
                      return Container(
                        padding: EdgeInsets.all(screenWidth * 0.025),
                        margin: EdgeInsets.only(bottom: screenHeight * 0.024),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 4,
                              offset: const Offset(0, 0),
                            ),
                          ],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child:
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            InkWell(
                               onTap: () => Navigator.pushNamed(context, AppRoutes.policyDetailScreen,
                               arguments: {
                                 "policyId" : policyDetail.id
                               }
                               ),
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      BahamasTextWidget(text: policyDetail.title ?? "No Title", color: AppColors.blackBlue, fontSize: screenWidth * 0.04, fontWeight: FontWeight.w700),
                                    ],
                                  ),
                                  SizedBox(height: screenHeight * 0.0097),
                                  BahamasTextWidget(
                                      text: policyDetail.description ?? "No description found",
                                      textAlign: TextAlign.start,
                                      color: AppColors.grey,
                                      fontSize: screenWidth * 0.026,
                                      fontWeight: FontWeight.w500),
                                  SizedBox(height: screenHeight * 0.0097),
                                  Divider(color: AppColors.black.withOpacity(.1)),
                                  SizedBox(height: screenHeight * 0.0097),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                ManageDateAndText(date:
                                // '28 Feb, 2025 11:30 AM',
                                changeDateFormatDHA(policyDetail.effectiveDate),

                                    text: 'Effective date'),
                                SizedBox(width: screenWidth * 0.045),
                                ManageDateAndText(date:
                                // '28 Feb, 2025 11:30 AM',
                                changeDateFormatUDHA(policyDetail.updatedAt),

                                    text: 'Last update'),
                              ],
                            ),
                            SizedBox(height: screenHeight * 0.012),
                           policyDetail.attachment == null  ? SizedBox.shrink():
                           Container(
                             padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                             decoration: BoxDecoration(borderRadius: BorderRadius.circular(5.r), border: Border.all(width: 1.w, color: AppColors.greyEC)),
                             child: Row(
                               crossAxisAlignment: CrossAxisAlignment.center,
                               children: [
                                 Image.asset(AppAssets.iconImageFile, width: 40.w, height: 40.w),
                                 SizedBox(width: 10.w),
                                 Column(
                                   crossAxisAlignment: CrossAxisAlignment.start,
                                   children: [
                                     BahamasTextWidget(text: "Image_png", color: AppColors.blackBlue, fontSize: 13.sp, fontWeight: FontWeight.w500),
                                     BahamasTextWidget(text: "1mb", color: AppColors.blackBlue, fontSize: 13.sp, fontWeight: FontWeight.w500),
                                   ],
                                 ),
                                 Spacer(),
                                 GestureDetector(
                                     onTap: () {
                                       _showFullImage(context, policyDetail.attachment ?? "");
                                       // Navigator.pushNamed(context, AppRoutes.policyDetailsScreen);
                                     },
                                     child: Image.asset(AppAssets.iconEye, width: 24.w, height: 24.w)),
                                 SizedBox(width: 10.w),
                                policyProvider.isLoadingAt(index) ? SizedBox(
                      width: 18.w, height: 18.w,
                                    child: Center(child: CircularProgressIndicator(strokeWidth: 2,),)): GestureDetector(
                                     onTap: () {
                                       policyProvider.setLoadingForIndex(index, true);
                                       policyProvider.downloadAndSaveImage(policyDetail.attachment ?? "").then((value) {
                                       policyProvider.setLoadingForIndex(index, false);
                                       },);
                                     },

                                     child: Image.asset(AppAssets.iconFileDownload, width: 24.w, height: 24.w)),
                               ],
                             ),
                           ),
                           // Column(
                           //    crossAxisAlignment: CrossAxisAlignment.start,
                           //    children: [
                           //      BahamasTextWidget(text: "Attachment", color: AppColors.grey, fontSize: screenWidth * 0.026, fontWeight: FontWeight.w600),
                           //      SizedBox(height: screenHeight * 0.012),
                           //      Container(
                           //        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.025, vertical: screenHeight * 0.0061),
                           //        decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(width: screenWidth * 0.0025, color: AppColors.greyEC)),
                           //        child: Row(
                           //          crossAxisAlignment: CrossAxisAlignment.center,
                           //          children: [
                           //            Image.asset(AppAssets.fileIcon, width: screenWidth * 0.1, height: screenHeight * 0.030),
                           //            SizedBox(width: screenWidth * 0.010),
                           //            Column(
                           //              crossAxisAlignment: CrossAxisAlignment.start,
                           //              children: [
                           //                BahamasTextWidget(text: "image_png", color: AppColors.blackBlue, fontSize: screenWidth * 0.034, fontWeight: FontWeight.w500),
                           //                BahamasTextWidget(text: "1mb", color: AppColors.blackBlue, fontSize: screenWidth * 0.034, fontWeight: FontWeight.w500),
                           //              ],
                           //            ),
                           //            const Spacer(),
                           //            GestureDetector(
                           //                onTap: () {
                           //                  Navigator.push(context, MaterialPageRoute(builder: (context)=>PolicyDetailsScreen()));
                           //                },
                           //                child: Image.asset(AppAssets.eye, width: screenWidth * 0.06, height: screenHeight * 0.029)),
                           //            SizedBox(width: screenWidth * 0.035),
                           //            Image.asset(AppAssets.dawalod, width: screenWidth * 0.06, height: screenHeight * 0.029),
                           //          ],
                           //        ),
                           //      ),
                           //    ],
                           //  ),
                            SizedBox(height: screenHeight * 0.012),
                            Row(
                              children: [
                                ClipRRect(borderRadius: BorderRadius.circular(35.r), child: CachedNetworkImage(
                                  placeholder: (context, url) => Container(
                                    width: 35.w, height: 35.w,
                                    color: Color(0xffEAF7FB),
                                    child: Icon(
                                      Icons.person,
                                      size: 25.sp,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      Container(
                                        width: 35.w, height: 35.w,
                                        color: Color(0xffEAF7FB),
                                        child: Icon(
                                          Icons.person,
                                          size: 25.sp,
                                          color: AppColors.primary,
                                        ),
                                      ),
                                  fit: BoxFit.cover, width: 35.w, height: 35.w,
                                  imageUrl: policyDetail.userId.image ?? "",) ),
                    //                           ClipRRect(
                    //                               borderRadius: BorderRadius.circular(screenWidth * 0.0875),
                    //                               child: CachedNetworkImage(
                    // imageUrl: policyDetail.userId.image ?? "",
                    //                                   // AppAssets.user1,
                    //                 placeholder: (context, url) => Container(
                    //                 height: 60,
                    //                 width: 60,
                    //                 color: Color(0xffEAF7FB),
                    //                 child: Icon(
                    //                 Icons.person,
                    //                 size: 40,
                    //                 color: AppColors.primary,
                    //                 ),
                    //                 ),
                    //                 errorWidget: (context, url, error) =>
                    //                 Container(
                    //                 height: 60,
                    //                 width: 60,
                    //                 color: Color(0xffEAF7FB),
                    //                 color: Color(0xffEAF7FB),
                    //                 child: Icon(
                    //                 Icons.person,
                    //                 size: 40,
                    //                 color: AppColors.primary,
                    //                 ),
                    //                 ),
                    //                                   // placeholder: (context, url) => CircularProgressIndicator(),
                    //                                   // errorWidget: (context, url, error) => Icon(Icons.error_outline_outlined),
                    //
                    //                                   fit: BoxFit.cover, width: screenWidth * 0.0875, height: screenHeight * 0.042)),
                                SizedBox(width: screenWidth * 0.025),
                                BahamasTextWidget(text: policyDetail.userId.name ?? "Unknown", color: AppColors.blackBlue, fontSize: screenWidth * 0.03, fontWeight: FontWeight.w600),
                                const Spacer(),
                                BahamasTextWidget(text: policyDetail.userId.constituencyName ?? "Not found", color: AppColors.grey, fontSize: screenWidth * 0.026, fontWeight: FontWeight.w500),
                              ],
                            )
                          ],
                        ),
                      );
                    },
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

class ManageDateAndText extends StatelessWidget {
  final String date;
  final String text;
  const ManageDateAndText({
    super.key,
    required this.date,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.r),
          color: AppColors.primaryLight,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(AppAssets.iconCalender, width: 14.w, height: 14.w),
            SizedBox(width: 5.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BahamasTextWidget(text: date, textAlign: TextAlign.start, color: AppColors.grey, fontSize: 9.sp, fontWeight: FontWeight.w600),
                BahamasTextWidget(text: text, textAlign: TextAlign.start, color: AppColors.grey, fontSize: 9.sp, fontWeight: FontWeight.w500),
              ],
            )
          ],
        ),
      ),
    );
  }
}


