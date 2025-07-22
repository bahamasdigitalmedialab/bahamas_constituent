import 'dart:developer';
import 'package:bahamas_constituent/screens/resourceCenter/provider/resource_provider.dart';
import '../../../utils/app_imports.dart';

class ResourcePiker extends StatefulWidget {
  final String category;

  const ResourcePiker({super.key, required this.category});

  @override
  State<ResourcePiker> createState() => _ResourcePikerState();
}

class _ResourcePikerState extends State<ResourcePiker> {
  double responsiveSize(double size) {
    return size;
  }
@override
  void initState() {
    // TODO: implement initState

  WidgetsBinding.instance.addPostFrameCallback((_) {
    final provider = Provider.of<ResourceProvider>(context, listen: false);
    provider.fetchCategoryDetail(widget.category);
  },);
    super.initState();
  }
  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    final provider = Provider.of<ResourceProvider>(context, listen: false);

    super.didChangeDependencies();
  }

  Future<void> showFilterDialog(BuildContext context) async {
    final List<String> categories = ["All","Received", "In Progress", "Resolved"];
    final provider = Provider.of<ResourceProvider>(context, listen: false);
    String? selectedCategory;

    DateTime selectedDate = DateTime.now();
    final screenWidth = MediaQuery.of(context).size.width;
PopScope(
  canPop: true,
  onPopInvokedWithResult: (didPop, result) => provider.clearQuery(),
  child: await showDialog(
  context: context,
  builder: (context) => Center(
    child: Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(16),
      child: Consumer<ResourceProvider>(
        builder: (context, resourceProvider, child) {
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
                        BahamasTextWidget(text: "Filter Resource",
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
                            Consumer<ResourceProvider>(
                                builder: (context, resourceProvider , _) {
                                  return Row(mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      BahamasTextWidget(text: "Selected Date:     ",
                                        color: AppColors.blackBlue,
                                      ),
                                      GestureDetector(
                                          onTap: () async {
                                            DateTime? selectedDate = await showDatePicker(context: context, firstDate: DateTime(2005), lastDate: DateTime.now(),);
                                            final formatedDate = selectedDate?.toLocal().toString() ?? "";
                                            final YMD = changeDateYMD(formatedDate);
                                            log("this is Selected $YMD");
                                            resourceProvider.setSelectedDate(
                                                YMD,
                                                selectedDate!
                                            );
                                          },
                                          child: BahamasTextWidget(text: resourceProvider.selectedDate,
                                            color: AppColors.blue,
                                            decoration: TextDecoration.underline,
                                            // color: AppColors.lightBlue,
                                          )
                                      ),
                                    ],
                                  );
                                }
                            ),
// DatePickerDialog(firstDate: DateTime(2000), lastDate: DateTime.now()),

                            // Category Chips
                            // const BahamasTextWidget(
                            //   text: "Select Category",
                            //   // fontWeight: FontWeight.w600,
                            //   // fontSize: 15,
                            // ),
                            // Wrap(
                            //   spacing: 8,
                            //   children: categories.map<Widget>((category) {
                            //     return FilterChip(
                            //       label: Text(category),
                            //       // selected: provider.selectedCategory == category,
                            //       // selected: selectedCategory == category,
                            //       onSelected: (bool selected) {
                            //         log('clicked');
                            //         // provider.setSelectedCategory(category);
                            //         // setState(() {
                            //         //   selectedCategory = selected ? category : null;
                            //         // });
                            //       },
                            //     );
                            //   }).toList(),
                            // ),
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
                        BahamasTextWidget(
                          text: "",
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                        ),
                        const SizedBox(height: 8),
                        // BahamasTextWidget(
                        //   text: "",
                        //   fontSize: 16,
                        //   color: AppColors.grey,
                        //   fontWeight: FontWeight.w400,
                        // ),
                        // const SizedBox(height: 24),
                        BahamasButton(
                          buttonColor: AppColors.whiteE3E3,
                          textColor: AppColors.black,
                          radius: BorderRadius.circular(98),
                          onTap:() {
                            // ResourceProvider.filterReports();
                            resourceProvider.clearQuery();
                            resourceProvider.searchResources("");
                            Navigator.pop(context);
                          },
                          buttonText: "Clear Filter",
                        ),
                        hSizedBox2,

                        BahamasButton(

                          radius: BorderRadius.circular(98),
                          onTap:() {
                            // ResourceProvider.filterReports();
                            if(resourceProvider.selectedDate != "Select Date"){
                              resourceProvider.searchResources(resourceProvider.selectedDate);
                            }
                            // resourceProvider.searchResources(resourceProvider.selectedDate);
                            Navigator.pop(context);
                          },
                          buttonText: "Apply Filter",
                        ),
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
) ,);

  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: CommonAppbar(
        title: "Resource Centre",
          // title: widget.category,


      ),
      body: Consumer<ResourceProvider>(
        builder: (context, resourceProvider, child) {
          final data = resourceProvider.filteredResourceDetail?.resourceList ?? [];
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.04, vertical: screenHeight * 0.022),
              child: resourceProvider.isLoading ? SizedBox.expand(child: Center(child: CircularProgressIndicator(),)):Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child:SizedBox(
                          // height:100,
                          child: BahamasTextFormField(
            // validator: null,
                            controller: resourceProvider.queryController,
                            isValidator: false,
                            onChanged: (value) {
                              log("value : $value");
                              resourceProvider.searchResources(value);
                            },
                            hintText: "Search",
                            prefixIcon: Icon(Icons.search),
                            suffixIcon: resourceProvider.queryController.text != "" ?
                            InkWell(
                                onTap: () {
                                  FocusManager.instance.primaryFocus?.unfocus();
                                  resourceProvider.queryController.clear();
                                  resourceProvider.searchResources("");
                                },
                                child: Icon(Icons.cancel_outlined)) : SizedBox(),
                          ),
                        ),
            
            
                        // Container(
                        //   decoration: BoxDecoration(
                        //     color: Colors.white,
                        //     boxShadow: [
                        //       BoxShadow(
                        //         color: Colors.black.withOpacity(0.2),
                        //         blurRadius: 4,
                        //         offset: const Offset(0, 0),
                        //       ),
                        //     ],
                        //     borderRadius: BorderRadius.all(Radius.circular(9.0)),
                        //     border: Border.all(color: Colors.grey.shade100),
                        //   ),
                        //   child: Padding(
                        //     padding: EdgeInsets.symmetric(
                        //         horizontal: responsiveSize(8.0)),
                        //     child: const TextField(
                        //       decoration: InputDecoration(
                        //         hintText: 'Search name',
                        //         prefixIcon: Icon(Icons.search),
                        //         border: InputBorder.none,
                        //       ),
                        //     ),
                        //   ),
                        // ),
                      ),
                      const SizedBox(width: 10),
                      CircleAvatar(
                        radius: 23,
                        backgroundColor: const Color(0XFF00778B),
                        child: IconButton(
                          icon: const Icon(
                            Icons.filter_alt_outlined,
                            color: Colors.white,
                          ),
                          onPressed: () {
                            showFilterDialog(context);
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: screenHeight * 0.003),
                  Padding(
                    padding: const EdgeInsets.only(top: 15),
                    child:
            
                    RefreshIndicator(
                      onRefresh: () => resourceProvider.fetchCategoryDetail(widget.category),
                      child: ListView(
                        shrinkWrap: true,
                          physics: AlwaysScrollableScrollPhysics(),
                        children: [
            
                              if(data.isEmpty)
                                SizedBox(
                                  height : screenHeight * 0.7,
                                    child: Center(child: BahamasTextWidget(text: "No Data Found"),)),
                          if(data.isNotEmpty)
                          ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: data.length ?? 0,
                            itemBuilder: (context, index) {
                              final detail = data[index];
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
                                  borderRadius: BorderRadius.circular(9.0),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: BahamasTextWidget(
                                              text: detail.title ?? "",
                                              color: AppColors.blackBlue,
                                              fontSize: screenWidth * 0.04,
                                              textAlign: TextAlign.start,
                                              fontWeight: FontWeight.w700),
                                        ),
                                        BahamasTextWidget(text: changeDateFormatUDHA(detail.createdAt),color: Color(0XFF555555),fontSize: 9,
                                        textAlign: TextAlign.end,
                                        )
                                      ],
                                    ),
                                    SizedBox(height: screenHeight * 0.0096),
                                    BahamasTextWidget(
                                        text:
                                        detail.description ?? "No Description",
                                        textAlign: TextAlign.start,
                                        color: AppColors.grey,
                                        fontSize: screenWidth * 0.026,
                                        fontWeight: FontWeight.w500),
                                    SizedBox(height: screenHeight * 0.012),
                                  detail.image != null ?   Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        BahamasTextWidget(
                                            text: "Attachment",
                                            color: AppColors.grey,
                                            fontSize: screenWidth * 0.028,
                                            fontWeight: FontWeight.w600),
                                        SizedBox(height: screenHeight * 0.012),
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: screenWidth * 0.025,
                                              vertical: screenHeight * 0.0061),
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(
                                                  width: screenWidth * 0.0025,
                                                  color: AppColors.greyEC)),
                                          child: Row(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Image.asset(AppAssets.fileIcon,
                                                  width: screenWidth * 0.1,
                                                  height: screenHeight * 0.030),
                                              SizedBox(width: screenWidth * 0.010),
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  BahamasTextWidget(
                                                      text: "image_png",
                                                      color: AppColors.blackBlue,
                                                      fontSize: screenWidth * 0.034,
                                                      fontWeight: FontWeight.w500),
                                                  BahamasTextWidget(
                                                      text: "1mb",
                                                      color: AppColors.blackBlue,
                                                      fontSize: screenWidth * 0.034,
                                                      fontWeight: FontWeight.w500),
                                                ],
                                              ),
                                              const Spacer(),
                                              GestureDetector(
                                                  onTap: () {
                                                    resourceProvider.showFullImage(context, detail.image ?? "");
                                                    // Action for eye icon
                                                  },
                                                  child: Image.asset(AppAssets.eye,
                                                      width: screenWidth * 0.06,
                                                      height: screenHeight * 0.029)),
                                              SizedBox(width: screenWidth * 0.035),
                                              resourceProvider.isLoadingAt(index) ? SizedBox(
                                                 width: 18.w, height: 18.w,
                                                 child: Center(child: CircularProgressIndicator(strokeWidth: 2,),)): GestureDetector(
                                                onTap: () {
                                                  resourceProvider.setLoadingForIndex(index, true);
                      resourceProvider.downloadImage(context, detail.image ?? "").then((value) {
                        resourceProvider.setLoadingForIndex(index, false);
                      },);
                                                },
                                                child: Image.asset(AppAssets.dawalod,
                                                    width: screenWidth * 0.06,
                                                    height: screenHeight * 0.029),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ) : SizedBox.shrink(),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },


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
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Expanded(
      flex: 1,
      child: Container(
        padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.025, vertical: screenHeight * 0.0061),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: AppColors.primaryLight,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(AppAssets.calendarProfileIcon,
                width: screenWidth * 0.035, height: screenHeight * 0.017),
            SizedBox(width: screenWidth * 0.012),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BahamasTextWidget(
                    text: date,
                    textAlign: TextAlign.start,
                    color: AppColors.grey,
                    fontSize: screenWidth * 0.026,
                    fontWeight: FontWeight.w600),
                BahamasTextWidget(
                    text: text,
                    textAlign: TextAlign.start,
                    color: AppColors.grey,
                    fontSize: screenWidth * 0.026,
                    fontWeight: FontWeight.w500),
              ],
            )
          ],
        ),
      ),
    );
  }
}
