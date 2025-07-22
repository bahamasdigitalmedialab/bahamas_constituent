import 'dart:developer';
import 'package:bahamas_constituent/screens/access_forums/provider/thread_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../utils/app_imports.dart';
import '../../access_forums/provider/access_forums_provider.dart';

class ThreadListScreen extends StatefulWidget {
  final String title;
  final String forumID;
  const ThreadListScreen({super.key, required this.title, required this.forumID});

  @override
  State<ThreadListScreen> createState() => _ThreadListScreenState();
}

class _ThreadListScreenState extends State<ThreadListScreen> {
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final provider = Provider.of<ThreadProvider>(context, listen: false);
      provider.fetchThreadList(widget.forumID);
      // provider.openTextField(false);
    });
    super.initState();
  }

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    final provider = Provider.of<ThreadProvider>(context, listen: false);
    provider.openTextField(false);
    provider.fetchThreadList(widget.forumID);

    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(
            context,
            AppRoutes.createThread,
            arguments: {"forumId": widget.forumID},
          );
          // Navigator.push(context, MaterialPageRoute(builder: (context) => ProposeBillScreen()));
        },
        backgroundColor: Color(0XFFE87B35),
        shape: CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      appBar: CommonAppbar(title: widget.title),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Consumer<ThreadProvider>(
          builder: (context, threadProvider, child) {
            final thread = threadProvider.threadListModel?.docs ?? [];
            return RefreshIndicator(
              onRefresh: () => threadProvider.fetchThreadList(widget.forumID),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  thread.isEmpty
                      ? SizedBox(
                        height: MediaQuery.of(context).size.height * 0.9,
                        child: Center(
                          child: BahamasTextWidget(text: "No Thread found"),
                        ),
                      )
                      : ListView.builder(
                        shrinkWrap: true,
                        itemCount: thread.length,
                        physics: AlwaysScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final threadData = thread[index];
                          final timeAgo = timeAgoSinceDate(
                            threadData.createdAt,
                          );
                          return thread.isEmpty
                              ? Center(
                                child: Text(
                                  "no forum found for this Category",
                                  style: TextStyle(
                                    color: AppColors.grey,
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              )
                              : Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 10.h,
                                ),
                                child: InkWell(
                                  onTap: () {
                                    threadProvider.selectedThreadId =
                                        threadData.id;
                                    threadProvider.selectedThreadImage =
                                        threadData.createdBy.image;
                                    threadProvider.selectedThreadUserName =
                                        threadData.createdBy.name;
                                    threadProvider.selectedThreadTitle =
                                        threadData.title;
                                    threadProvider.contentController.text =
                                        threadData.content!;
                                    // Navigator.of(context).pop();
                                    // Navigator.pushNamed(
                                    //     context, AppRoutes.commentReplyScreen,
                                    //     arguments: {
                                    //       "pageTitle": widget.pageTitle,
                                    //       "threadId": threadData.id
                                    //     });
                                    Navigator.pushNamed(
                                      context,
                                      AppRoutes.threadReply,
                                      arguments: {
                                        "pageTitle": threadData.title,
                                        // "pageTitle": widget.title,
                                        "threadID": threadData.id,
                                      },
                                    );
                                  },
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(10.r),
                                        decoration: BoxDecoration(
                                          color: AppColors.white,
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(
                                                0.2,
                                              ),
                                              blurRadius: 4,
                                              offset: Offset(0, 0),
                                            ),
                                          ],
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        35.r,
                                                      ),
                                                  child: CachedNetworkImage(
                                                    placeholder: (context, url) => Container(
                                                      width: 35.w,
                                                      height: 35.w,
                                                      color: Color(0xffEAF7FB),
                                                      child: Icon(
                                                        Icons.person,
                                                        size: 35.sp,
                                                        color: AppColors.primary,
                                                      ),
                                                    ),
                                                    errorWidget: (context, url, error) =>  Container(
                                                      width: 35.w,
                                                      height: 35.w,
                                                      color: Color(0xffEAF7FB),
                                                      child: Icon(
                                                        Icons.person,
                                                        size: 35.sp,
                                                        color: AppColors.primary,
                                                      ),
                                                    ),
                                                    // placeholder:
                                                    //     (
                                                    //       context,
                                                    //       url,
                                                    //     ) => Center(
                                                    //       child:
                                                    //           CircularProgressIndicator(),
                                                    //     ),
                                                    // errorWidget:
                                                    //     (
                                                    //       context,
                                                    //       url,
                                                    //       error,
                                                    //     ) => Image.asset(
                                                    //       "assets/images/men4.png",
                                                    //       width: 35.w,
                                                    //       height: 35.w,
                                                    //     ),
                                                    imageUrl:
                                                        threadData
                                                            .createdBy
                                                            .image,
                                                    fit: BoxFit.cover,
                                                    width: 35.w,
                                                    height: 35.w,
                                                  ),
                                                ),
                                                SizedBox(width: 7.w),
                                                BahamasTextWidget(
                                                  text:
                                                      threadData.createdBy.name,
                                                  color: AppColors.blackBlue,
                                                  fontSize: 15.sp,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                                SizedBox(width: 5.w),
                                                Image.asset(
                                                  AppAssets.iconRightBg,
                                                  width: 14.w,
                                                  height: 14.w,
                                                ),
                                                Spacer(),
                                                BahamasTextWidget(
                                                  text: timeAgo,
                                                  color: AppColors.grey,
                                                  fontSize: 13.sp,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                                SizedBox(width: 5.w),
                                                threadProvider.isYou(
                                                      threadData.createdBy.id,
                                                    )
                                                    ? GestureDetector(
                                                      onTap: () {
                                                        showModalBottomSheet(
                                                          context: context,
                                                          builder: (context) {
                                                            return Consumer<
                                                              AccessForumsProvider
                                                            >(
                                                              builder: (
                                                                BuildContext
                                                                context,
                                                                controller,
                                                                Widget? child,
                                                              ) {
                                                                return ListView(
                                                                  shrinkWrap:
                                                                      true,
                                                                  padding:
                                                                      EdgeInsets.only(
                                                                        left:
                                                                            16.w,
                                                                        bottom:
                                                                            40.h,
                                                                        right:
                                                                            16.w,
                                                                        top:
                                                                            5.h,
                                                                      ),
                                                                  children: [
                                                                    Center(
                                                                      child: Container(
                                                                        height:
                                                                            3.h,
                                                                        width:
                                                                            30.w,
                                                                        color:
                                                                            AppColors.blackBlue,
                                                                      ),
                                                                    ),
                                                                    SizedBox(
                                                                      height:
                                                                          40.h,
                                                                    ),
                                                                    InkWell(
                                                                      onTap: () {
                                                                        threadProvider.selectedThreadId =
                                                                            threadData.id;
                                                                        threadProvider.selectedThreadImage =
                                                                            threadData.createdBy.image;
                                                                        threadProvider.selectedThreadUserName =
                                                                            threadData.createdBy.name;
                                                                        threadProvider.selectedThreadTitle =
                                                                            threadData.title;
                                                                        threadProvider
                                                                            .contentController
                                                                            .text = threadData.content!;
                                                                        controller
                                                                            .changeEdit(
                                                                              true,
                                                                            );
                                                                        Navigator.of(
                                                                          context,
                                                                        ).pop();
                                                                        Navigator.pushNamed(
                                                                          context,
                                                                          AppRoutes
                                                                              .editThread,
                                                                          arguments: {
                                                                            "threadId":
                                                                                threadData.id,
                                                                          },
                                                                        );
                                                                      },
                                                                      child: Container(
                                                                        height:
                                                                            45.h,
                                                                        width:
                                                                            double.infinity,
                                                                        decoration: BoxDecoration(
                                                                          borderRadius: BorderRadius.circular(
                                                                            100.r,
                                                                          ),
                                                                          border: Border.all(
                                                                            color:
                                                                                controller.isSelected ==
                                                                                        true
                                                                                    ? AppColors.primary
                                                                                    : AppColors.transparent,
                                                                            width:
                                                                                1.w,
                                                                          ),
                                                                        ),
                                                                        child: Center(
                                                                          child: Row(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.center,
                                                                            mainAxisAlignment:
                                                                                MainAxisAlignment.center,
                                                                            children: [
                                                                              Icon(
                                                                                Icons.edit,
                                                                                color:
                                                                                    controller.isSelected ==
                                                                                            true
                                                                                        ? AppColors.primary
                                                                                        : AppColors.blackBlue,
                                                                              ),
                                                                              SizedBox(
                                                                                width:
                                                                                    5.w,
                                                                              ),
                                                                              BahamasTextWidget(
                                                                                text:
                                                                                    "Edit",
                                                                                color:
                                                                                    controller.isSelected ==
                                                                                            true
                                                                                        ? AppColors.primary
                                                                                        : AppColors.blackBlue,
                                                                                fontSize:
                                                                                    18.sp,
                                                                                fontWeight:
                                                                                    FontWeight.w700,
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    SizedBox(
                                                                      height:
                                                                          15.h,
                                                                    ),
                                                                    InkWell(
                                                                      onTap: () {
                                                                        controller.changeEdit(
                                                                          false,
                                                                        );
                                                                        Navigator.of(
                                                                          context,
                                                                        ).pop();
                                                                        log(
                                                                          "comments menu clicked",
                                                                        );
                                                                        showDialog(
                                                                          context:
                                                                              context,
                                                                          builder: (
                                                                            BuildContext
                                                                            context,
                                                                          ) {
                                                                            return AlertDialog(
                                                                              contentPadding: EdgeInsets.symmetric(
                                                                                vertical:
                                                                                    10.h,
                                                                                horizontal:
                                                                                    10.w,
                                                                              ),
                                                                              backgroundColor:
                                                                                  AppColors.white,
                                                                              content: SizedBox(
                                                                                height:
                                                                                    250.h,
                                                                                child: Column(
                                                                                  crossAxisAlignment:
                                                                                      CrossAxisAlignment.center,
                                                                                  children: [
                                                                                    Row(
                                                                                      crossAxisAlignment:
                                                                                          CrossAxisAlignment.start,
                                                                                      mainAxisAlignment:
                                                                                          MainAxisAlignment.spaceBetween,
                                                                                      children: [
                                                                                        SizedBox(
                                                                                          height:
                                                                                              30.h,
                                                                                          width:
                                                                                              30.w,
                                                                                        ),
                                                                                        Image.asset(
                                                                                          AppAssets.iconDeleteCircle,
                                                                                          height:
                                                                                              100.w,
                                                                                          width:
                                                                                              100.w,
                                                                                        ),
                                                                                        InkWell(
                                                                                          onTap: () {
                                                                                            Navigator.of(
                                                                                              context,
                                                                                            ).pop();
                                                                                          },
                                                                                          child: Image.asset(
                                                                                            AppAssets.iconClear,
                                                                                            height:
                                                                                                35.w,
                                                                                            width:
                                                                                                35.w,
                                                                                            fit:
                                                                                                BoxFit.fill,
                                                                                          ),
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                    SizedBox(
                                                                                      height:
                                                                                          10.h,
                                                                                    ),
                                                                                    BahamasTextWidget(
                                                                                      text:
                                                                                          "Are you sure?",
                                                                                      fontSize:
                                                                                          20.sp,
                                                                                      fontWeight:
                                                                                          FontWeight.w600,
                                                                                      color:
                                                                                          AppColors.blackBlue,
                                                                                    ),
                                                                                    BahamasTextWidget(
                                                                                      text:
                                                                                          "Are you sure you want to Delete this Thread?",
                                                                                      fontSize:
                                                                                          16.sp,
                                                                                      fontWeight:
                                                                                          FontWeight.w400,
                                                                                      color:
                                                                                          AppColors.grey,
                                                                                    ),
                                                                                    SizedBox(
                                                                                      height:
                                                                                          15.h,
                                                                                    ),
                                                                                    Padding(
                                                                                      padding: EdgeInsets.symmetric(
                                                                                        horizontal:
                                                                                            45.w,
                                                                                      ),
                                                                                      child: BahamasButton(
                                                                                        height:
                                                                                            40.h,
                                                                                        textStyle: GoogleFonts.montserrat(
                                                                                          fontSize:
                                                                                              14.sp,
                                                                                          fontWeight:
                                                                                              FontWeight.w700,
                                                                                          color:
                                                                                              AppColors.white,
                                                                                        ),
                                                                                        radius: BorderRadius.circular(
                                                                                          50.r,
                                                                                        ),
                                                                                        onTap: () async {
                                                                                          // Navigator.of(context).pop();
                                                                                          await threadProvider
                                                                                              .deleteThread(
                                                                                                threadData.id,
                                                                                              )
                                                                                              .then(
                                                                                                (
                                                                                                  value,
                                                                                                ) => threadProvider.fetchThreadList(
                                                                                                  widget.forumID,
                                                                                                ),
                                                                                              );

                                                                                          Navigator.of(
                                                                                            context,
                                                                                          ).pop();
                                                                                          log(
                                                                                            "confirm Delete thread",
                                                                                          );
                                                                                        },
                                                                                        buttonText:
                                                                                            'Yes, Confirm',
                                                                                      ),
                                                                                    ),
                                                                                  ],
                                                                                ),
                                                                              ),
                                                                            );
                                                                          },
                                                                        );
                                                                      },
                                                                      child: Container(
                                                                        height:
                                                                            45.h,
                                                                        width:
                                                                            double.infinity,
                                                                        decoration: BoxDecoration(
                                                                          borderRadius: BorderRadius.circular(
                                                                            100.r,
                                                                          ),
                                                                          border: Border.all(
                                                                            color:
                                                                                controller.isSelected ==
                                                                                        false
                                                                                    ? AppColors.primary
                                                                                    : AppColors.transparent,
                                                                            width:
                                                                                1.w,
                                                                          ),
                                                                        ),
                                                                        child: Center(
                                                                          child: Row(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.center,
                                                                            mainAxisAlignment:
                                                                                MainAxisAlignment.center,
                                                                            children: [
                                                                              Image.asset(
                                                                                AppAssets.iconDelect,
                                                                                color:
                                                                                    controller.isSelected ==
                                                                                            false
                                                                                        ? AppColors.primary
                                                                                        : AppColors.blackBlue,
                                                                                width:
                                                                                    20.w,
                                                                                height:
                                                                                    20.w,
                                                                              ),
                                                                              SizedBox(
                                                                                width:
                                                                                    8.w,
                                                                              ),
                                                                              BahamasTextWidget(
                                                                                text:
                                                                                    "Delete",
                                                                                color:
                                                                                    controller.isSelected ==
                                                                                            false
                                                                                        ? AppColors.primary
                                                                                        : AppColors.blackBlue,
                                                                                fontSize:
                                                                                    18.sp,
                                                                                fontWeight:
                                                                                    FontWeight.w700,
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                );
                                                              },
                                                            );
                                                          },
                                                        );
                                                      },
                                                      child: Icon(
                                                        Icons
                                                            .more_horiz_outlined,
                                                        color:
                                                            AppColors.blackBlue,
                                                      ),
                                                    )
                                                    : SizedBox.shrink(),
                                              ],
                                            ),
                                            SizedBox(height: 10.h),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                left: 42.w,
                                              ),
                                              child: BahamasTextWidget(
                                                text: threadData.content ?? "",
                                                textAlign: TextAlign.start,
                                                color: AppColors.grey,
                                                fontSize: 13.sp,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            SizedBox(height: 8.h),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 10.h),
                                      Row(
                                        children: [
                                          Image.asset(
                                            AppAssets.massageChats,
                                            width: 15.w,
                                            height: 15.w,
                                          ),
                                          SizedBox(width: 5.w),
                                          BahamasTextWidget(
                                            text:
                                                "${threadData.commentCount} replies",
                                            color: AppColors.blackBlue,
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                        },
                      ),

                  // SizedBox(
                  //   height: 10,
                  // ),
                  // Card(
                  //   elevation: 1,
                  //   child: ThreadList_widget(),
                  // ),
                  // const SizedBox(height: 16),
                  // Row(
                  //   children: [
                  //     Image.asset(AppAssets.massageChats),
                  //     SizedBox(
                  //       width: 8,
                  //     ),
                  //     const Text(
                  //       "26 replies.",
                  //       style: TextStyle(
                  //         fontSize: 16,
                  //         fontWeight: FontWeight.w500,
                  //         color: Colors.black87,
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  // SizedBox(
                  //   height: 10,
                  // ),
                  // Card(
                  //   elevation: 1,
                  //   child: ThreadList_widget(),
                  // ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
