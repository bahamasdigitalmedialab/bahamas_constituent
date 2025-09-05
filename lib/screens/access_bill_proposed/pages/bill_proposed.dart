import 'dart:developer';



import '../../../utils/app_imports.dart';
import '../provider/bill_proposal_provider.dart';
import '../widget/bill_proposed_widgets.dart';
import '../widget/bill_propose_Screen.dart';

class BillProposedScreen extends StatefulWidget {
  const BillProposedScreen({super.key});

  @override
  State<BillProposedScreen> createState() => _BillProposedScreenState();
}

class _BillProposedScreenState extends State<BillProposedScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<BillProposalProvider>(context, listen : false);
      provider.fetchIssueList();
      provider.clearFilterQuery();
    // provider.fetchIssueList();
    });
    super.initState();

  }
  void showFilterDialog(BuildContext context) {
    final List<String> categories = ["All","Received", "In Progress", "Resolved"];
    final provider = Provider.of<BillProposalProvider>(context, listen: false);
    String? selectedCategory;

    DateTime selectedDate = DateTime.now();
    final screenWidth = MediaQuery.of(context).size.width;

    showDialog(
      context: context,
      builder: (context) => Center(
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          child: Consumer<BillProposalProvider>(
            builder: (context, issueReportProvider, child) {
              return  SizedBox(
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
                          onPressed: () => Navigator.of(context).pop(),
                          icon: Container(
                            padding: EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.close,
                              color: AppColors.white,
                              size: 12,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Column(

                          children: [
                            BahamasTextWidget(text: "Filter Bill Proposals",
                              fontWeight: FontWeight.w600,
                              fontSize: 20,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Date Picker Button
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     const BahamasTextWidget(
//                                       text: "Select Date",
//                                       // fontWeight: FontWeight.w600,
//                                       // fontSize: 15,
//                                     ),
//                                     TextButton(
//                                       onPressed: () async {
//                                         final pickedDate = await showDatePicker(
//                                           context: context,
//                                           initialDate: selectedDate,
//                                           firstDate: DateTime(2020),
//                                           lastDate: DateTime(2100),
//                                         );
//                                         if (pickedDate != null) {
// issueReportProvider.setFilterDate(pickedDate);
//                                           // setState(() {
//                                           //   selectedDate = pickedDate;
//                                           // });
//                                         }
//                                       },
//                                       child: Text("${issueReportProvider.filterSelectedDate.toLocal()}".split(' ')[0]),
//                                     ),
//                                   ],
//                                 ),

                                const SizedBox(height: 16),

                                // Category Chips
                                const BahamasTextWidget(
                                  text: "Select Category",
                                  // fontWeight: FontWeight.w600,
                                  // fontSize: 15,
                                ),
                                Wrap(
                                  spacing: 8,
                                  children: categories.map<Widget>((category) {
                                    return FilterChip(
                                      label: Text(category),
                                      selected: provider.selectedCategory == category,
                                      // selected: selectedCategory == category,
                                      onSelected: (bool selected) {
                                        log('clicked');
                                        provider.setSelectedCategory(category);
                                        // setState(() {
                                        //   selectedCategory = selected ? category : null;
                                        // });
                                      },
                                    );
                                  }).toList(),
                                ),
                              ],
                            ),
                            // Transform.translate(
                            //   offset: Offset(0, -15),
                            //   child: Container(
                            //     height: 100,
                            //     width: 100,
                            //     decoration: BoxDecoration(
                            //       color: topColor ?? AppColors.secondary,
                            //       shape: BoxShape.circle,
                            //     ),
                            //     child: Center(
                            //       child: Icon(
                            //         iconData ?? Icons.check_rounded,
                            //         color: AppColors.white,
                            //         size: 70,
                            //       ),
                            //     ),
                            //   ),
                            // ),
                            // BahamasTextWidget(
                            //   text: "",
                            //   fontWeight: FontWeight.w600,
                            //   fontSize: 20,
                            // ),
                            // const SizedBox(height: 8),
                            // BahamasTextWidget(
                            //   text: "",
                            //   fontSize: 16,
                            //   color: AppColors.grey,
                            //   fontWeight: FontWeight.w400,
                            // ),
                            const SizedBox(height: 16),
                            // Category Chips
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                const BahamasTextWidget(
                                  text: "Select Date :",
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                                SizedBox(
                                  width: 20.w,
                                ),
                                GestureDetector(
                                    onTap: () async {
                                      // DateTime? selectedDate = await showDatePicker(context: context, firstDate: DateTime(2005), lastDate: DateTime.now(),);
                                      DateTimeRange? selectedDate2 =
                                      await showDateRangePicker(
                                        context: context,
                                        firstDate: DateTime(2005),
                                        lastDate: DateTime.now(),
                                      );
                                      if (selectedDate2?.start != null &&
                                          selectedDate2?.end != null) {
                                        issueReportProvider
                                            .setFilterStartEndDate(
                                            changeDateYMD(selectedDate2!
                                                .start
                                                .toString()),
                                            changeDateYMD(selectedDate2
                                                .end
                                                .toString()));
                                      }
                                      // final formatedDate = selectedDate?.toLocal().toString() ?? "";
                                      // final YMD = changeDateYMD(formatedDate);
                                      // log(" $YMD");
                                      // issueReportProvider.setSelectedDate(
                                      //     YMD,
                                      //     selectedDate!
                                      // );
                                    },
                                    // child: BahamasTextWidget(text: "Selected Date",
                                    child: BahamasTextWidget(

                                      text:
                                      issueReportProvider.startDate ==
                                          "" &&
                                          issueReportProvider.endDate ==
                                              ""
                                          ? "Select Range"
                                          : "${issueReportProvider.startDate} - ${issueReportProvider.endDate}",



                                      decoration: TextDecoration.underline,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.blackBlue,

                                    )),
                              ],
                            ),
                            const SizedBox(height: 24),
                            // BahamasButton(
                            //
                            //   radius: BorderRadius.circular(98),
                            //   onTap:() {
                            //     issueReportProvider.filterReports();
                            //     Navigator.pop(context);
                            //   },
                            //   buttonText: "Apply Filter",
                            // ),
                            Row(children: [
                              Expanded(
                                flex: 1,
                                child: BahamasButton(
                                  height: 35.h,
                                  radius: BorderRadius.circular(98),
                                  onTap: () {
                                    issueReportProvider.clearFilterQuery();
                                    Navigator.pop(context);
                                  },
                                  buttonText: "Clear Filter",
                                  textSize: 17.sp,
                                  buttonColor: AppColors.grey,
                                  // textColor: AppColors.black,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                flex: 1,
                                child: BahamasButton(
                                  height: 35.h,
                                  radius: BorderRadius.circular(98),
                                  onTap: () {
                                    issueReportProvider.filterReports();
                                    Navigator.pop(context);
                                  },
                                  textSize: 17.sp,
                                  buttonText: "Apply Filter",
                                ),
                              ),
                            ],),
                            hSizedBox2,
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    // final provider = Provider.of<IssueProvider>(context, listen : false);
    return Scaffold(
      appBar: CommonAppbar(title: "Bill Proposed"),
      body: Consumer<BillProposalProvider>(builder: (context, billProposalProvider, child) {
        final issueReport = billProposalProvider.filteredIssueList?.docs ?? [];
        return billProposalProvider.isLoading ? SizedBox(
            height: MediaQuery.of(context).size.height * 0.8,
            child: Center(child: CircularProgressIndicator())):Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              Row(children: [
                  Expanded(
                    child: BahamasTextFormField(
                      onChanged: (value) {
                        billProposalProvider.filterIssues(value);
                            },
                            controller: billProposalProvider.queryController,
                            isValidator: false,
                            prefixIcon: Icon(Icons.search),
                            suffixIcon: billProposalProvider.queryController.text != '' ? InkWell(
                          onTap: () {
                            billProposalProvider.queryController.clear();
                            billProposalProvider.filterIssues("");
                            FocusManager.instance.primaryFocus?.unfocus();
                          },
                          child: Icon(Icons.cancel_outlined)) : SizedBox(),
                      // suffixIcon: issueReportProvider.queryController.text != '' ? InkWell(
                      //     onTap: () {
                      //       issueReportProvider.queryController.clear();
                      //       issueReportProvider.filterIssues("");
                      //       FocusManager.instance.primaryFocus?.unfocus();
                      //     },
                      //     child: Icon(Icons.cancel_outlined)) : SizedBox(),
                      hintText: "Search by title, Status, or description",
                    ),
                  ),
                  wSizedBox1,
                  InkWell(
                    onTap: () {
                      showFilterDialog(context);
                    },
                    child: Container(
                      height: 48.sp,
                      width: 48.sp,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      padding: EdgeInsets.all(5),
                      child: Image.asset(AppAssets.filterIcon, height: 40.sp, width: 40.sp,),
                    ),
                  ),
                ],
              ),
              hSizedBox1,
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    await billProposalProvider.fetchIssueList();
                    billProposalProvider.clearFilterQuery();

                  },
                  child: billProposalProvider.isLoading ? Center(child: CircularProgressIndicator()):
                  billProposalProvider.filteredIssueList == null ||
                      issueReport.isEmpty
                      ? Center(child: BahamasTextWidget(text: "No Bill Proposal found"))
                      :
                  issueReport.isEmpty ? Center(child: CircularProgressIndicator(),): ListView.builder( itemCount:  issueReport.length,
                    itemBuilder: (context, index) {
                      final issueData = billProposalProvider
                          .filteredIssueList!.docs?[index];
                      DateTime parsed = DateTime.parse(issueData!.dateReported);
                      // String formattedTime = DateFormat('d MMM, yyyy hh:mm a').format(parsed);
                      String formattedTime = changeDateFormatDHA(issueData.dateReported);
                      final date = changeDateFormatHs(parsed.toString());
                      log(formattedTime);
                      return   BillProposedWidget(status: issueData.status == "Open" ? "Recieved" : issueData.status,
                        // title: issueData.title,
                        // reportedBy: ,
                        reportedBy: issueData.reportedByName,
                        id: issueData.id,
                        issueId: issueData.titleId,dateTime: issueData.dateReported,);
                    },),
                ),
              ),
              // IssuesReportedWidget(status: "Resolved"),
              // IssuesReportedWidget(status: ""),
              // IssuesReportedWidget(status: "Resolved"),
              // IssuesReportedWidget(status: "In Progress"),
              // IssuesReportedWidget(status: ""),
              // IssuesReportedWidget(status: ""),
              // IssuesReportedWidget(status: "In Progress"),
            ],
          ),
        );
      },),
      // Add the FloatingActionButton here
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => ProposeBillScreen()));
        },
        backgroundColor: Color(0XFFE87B35),
        shape: CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}