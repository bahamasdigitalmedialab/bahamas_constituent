import 'dart:developer';

import 'package:bahamas_constituent/utils/app_imports.dart';
import 'package:cached_network_image/cached_network_image.dart';

class AccessForumsWidget extends StatelessWidget {
  final String title;
  final String? category;
  final dynamic image;
  final String? commentsNumber;
  final String? threadsNumber;
  final String? newThreadsNumber;
  final String? membersNumber;
  final String? time;
  final VoidCallback onTap;
  const AccessForumsWidget(
      {super.key,
      required this.title,
      this.category,
      this.image,
      this.commentsNumber,
      this.time,
      this.threadsNumber,
      this.membersNumber,
      this.newThreadsNumber,
        required this.onTap,
      });

  @override
  Widget build(BuildContext context) {

    final screenWidth = MediaQuery.of(context).size.width;
    double responsiveSize(double size) {
      return size * (screenWidth / 375);
    }
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: w,
        margin: EdgeInsets.only(bottom: 10, top: 10),
        padding: EdgeInsets.symmetric(horizontal: 13, vertical: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
          boxShadow: [BoxShadow(blurRadius: 4, color: AppColors.shadow)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  // backgroundImage: CachedNetworkImageProvider(
                  //   image,
                  //   errorListener: (p0) {},
                  // ),

                  borderRadius: BorderRadius.circular(
                    35.r,
                  ),
                  // radius: responsiveSize(20),
                  child: CachedNetworkImage(
                    imageUrl:
                    image ?? "",
                    placeholder:
                        (context, url) => Container(
                          width: 38.h,
                          height: 38.w,
                          padding: EdgeInsets.all(4),
                      color: Color(0xffEAF7FB),
                      child: Icon(
                        Icons.category,
                        size: 32.w,
                        color: AppColors.primary,
                      ),
                    ),
                    errorWidget:
                        (context, url, error) =>
                        Container(
                          width: 38.h,
                          height: 38.w,
                          padding: EdgeInsets.all(4),
                          color: Color(0xffEAF7FB),
                          child: Icon(
                            Icons.category,
                            size: 32.w,
                            color: AppColors.primary,
                          ),
                        ),

                    // errorBuilder: (context, error, stackTrace) => Icon(Icons.error_outline_outlined),
                    fit: BoxFit.cover,
                    width: 38.h,
                    height: 38.w,
                  ),

                ),
                SizedBox(
                  width: 7.w,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BahamasTextWidget(
                        text: title,
                        fontSize: 13.sp,
                        textAlign: TextAlign.start,
                        fontWeight: FontWeight.w700,
                      ),
                      BahamasTextWidget(
                        text: category ?? "Category",
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: AppColors.grey,
                      ),
                    ],
                  ),
                ),
                if(newThreadsNumber != "0")
                Container(
                  padding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
                  decoration: BoxDecoration(
                    color: AppColors.green,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: BahamasTextWidget(
                    text: "${newThreadsNumber ?? "5"} New threads",
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                  ),
                )
              ],
            ),
            hSizedBox1,
            Row(
              children: [
                Expanded(
                    child: forumNumberWidget(
                        "No. of Members", membersNumber ?? "20")),
                wSizedBox1,
                Expanded(
                    child: forumNumberWidget(
                        "No. of Threads", threadsNumber ?? "20")),
                wSizedBox1,
                Expanded(
                    child: forumNumberWidget(
                        "No. of Comments", commentsNumber ?? "20")),
              ],
            ),
            hSizedBox1,
            time!.isEmpty ? SizedBox.shrink():Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                BahamasTextWidget(
                  text: "Last Checked",
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
                BahamasTextWidget(
                  text: "Time ${time ?? "09: 00: 08 : AM"}",
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: AppColors.grey,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget forumNumberWidget(String title, String number) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        color: AppColors.secondaryLight,
      ),
      child: Column(
        children: [
          BahamasTextWidget(
            text: number,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
          wSizedBox1,
          BahamasTextWidget(
            text: title,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}
