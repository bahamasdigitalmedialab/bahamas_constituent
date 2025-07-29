import 'dart:developer';

import 'package:bahamas_constituent/screens/resourceCenter/provider/resource_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../utils/app_imports.dart';
class ResourceCentre extends StatefulWidget {
  const ResourceCentre({super.key});
  @override
  State<ResourceCentre> createState() => _ResourceCentreState();
}
class _ResourceCentreState extends State<ResourceCentre> {
  @override
  void initState() {
    // TODO: implement initState
WidgetsBinding.instance.addPostFrameCallback((_) {
  final provider = Provider.of<ResourceProvider>(context, listen: false);
  provider.fetchCategoryList();
// log("category length : ${provider.resourceCategoryList?.resourceCategoryDetail?.length}");
},);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> resourceItems = [
      {
        'title': "Government Policies",
        'image': AppAssets.gov2,
        'showNotificationDot': false,
        'visible': true,
      },
      {
        'title': "Community services & support",
        'image': AppAssets.comm3,
        'showNotificationDot': false,
        'visible': true,
      },
      {
        'title': "MP announcements & reports",
        'image': AppAssets.ann2,
        'showNotificationDot': false,
        'visible': true,
      },
      {
        'title': "Guidelines & how to documents",
        'image': AppAssets.guid2,
        'showNotificationDot': false,
        'visible': true,
      },
      {
        'title': "Legal & compliance documents",
        'image': AppAssets.legal2,
        'showNotificationDot': false,
        'visible': true,
      },
    ];
    return Scaffold(
      appBar: CommonAppbar(title: 'Resource Centre'),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Consumer<ResourceProvider>(
            builder: (context, resourceProvider, child) {
              final category = resourceProvider.resourceCategoryList?.resourceCategoryDetail;
              // return resourceProvider.isLoading ? Center(child: CircularProgressIndicator(),):category == null  ?
              // SizedBox.expand(child: Center(child: BahamasTextWidget(text: "No Data Found"),),):
             return RefreshIndicator(
                onRefresh: () {
                return  resourceProvider.fetchCategoryList();
                },
                child: ListView(
                 shrinkWrap: true,
                  physics: AlwaysScrollableScrollPhysics(),
                  children: [
                    if(resourceProvider.isLoading)
                      SizedBox.expand(child: Center(child: CircularProgressIndicator(),)),
                    if(category == [])
                      SizedBox.expand(child: Center(child: BahamasTextWidget(text: "No Data Found"),),),
                    if(!resourceProvider.isLoading && category !=[])
                    GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 15.0,
                        mainAxisSpacing: 15.0,
                        childAspectRatio: 0.9,
                      ),
                      itemCount: category?.length,
                      itemBuilder: (context, index) {
                        final item = resourceItems[index];
                        final categoryDetail = category?[index];
                        return GestureDetector(
                          onTap:() {
                            log("clicked");
                            Navigator.pushNamed(context, AppRoutes.resourcesList,arguments: {
                              "category" : categoryDetail?.category,
                            });
                          },
                          child: ForumsNotifications(
                            title: categoryDetail?.category ?? "",
                            image: categoryDetail?.image ?? "",
                            // image: item['image'],
                            showNotificationDot: item['showNotificationDot'],
                            isVisible: true,
                            // isVisible: item['visible'],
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

  Widget ForumsNotifications({
    required String title,
    required String image,
    bool showNotificationDot = false,
    bool isVisible = true,
  }) {
    return Opacity(
      opacity: isVisible ? 1.0 : 0.0,
      child: IgnorePointer(
        ignoring: !isVisible,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
            boxShadow: [
              BoxShadow(blurRadius: 4, color: Colors.grey.withOpacity(0.2))
            ],
          ),
            // onTap: isVisible
            //     ? () {
            // }
            //     : null,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 60,
                    width: 60,
                    padding: const EdgeInsets.all(15),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0XFFFCF1E8),
                    ),
                    // Image.asset(image),
                    child:CachedNetworkImage(imageUrl: image, fit: BoxFit.cover,
                    errorWidget: (context, url, error) => Image.asset(AppAssets.legal2),
                    placeholder: (context, url) => Image.asset(AppAssets.legal2),
                    ),
                  ),
                  if (showNotificationDot)
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Text(
                            "1",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.center,
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.nunitoSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF0D0221),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
