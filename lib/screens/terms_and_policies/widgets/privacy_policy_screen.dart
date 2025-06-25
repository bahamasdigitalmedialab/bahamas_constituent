import 'package:bahamas_constituent/utils/app_imports.dart';

import '../../../components/sizes_box.dart';
import '../provider/term_provider.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  @override
  void initState() {
    final termProvider = Provider.of<TermProvider>(context , listen: false);
    termProvider.fetchContent("terms-and-condition");
    // TODO: implement initState
    super.initState();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Privacy Policy"),
      body: Consumer<TermProvider>(builder: (context, value, child) {
        final data = value.termContent?.data;
        return value.isLoading ? Center(child: CircularProgressIndicator(),):SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 20.h),
            child: Column(
              children: [
                data == null ?Center(child: BahamasTextWidget(text: "No Data Found"),) : Html(data: data.description),

                // BahamasTextWidget(
                //   textAlign: TextAlign.justify,
                //   text:data?.description,
                //   color: AppColors.grey,fontSize: 14.sp,fontWeight: FontWeight.w500,
                // ),
                SizedBox(height: 20.h),

              ],
            ),
          ),
        );
      },

      ),
    );
  }
}
