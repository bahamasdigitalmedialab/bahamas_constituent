import '../provider/term_provider.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';


class TermsAndConditionScreen extends StatefulWidget {
  const TermsAndConditionScreen({super.key});

  @override
  State<TermsAndConditionScreen> createState() => _TermsAndConditionScreenState();
}

class _TermsAndConditionScreenState extends State<TermsAndConditionScreen> {
  @override
  void initState() {

    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final termProvider = Provider.of<TermProvider>(context , listen: false);
      termProvider.fetchContent("terms-and-condition");
    },);
    super.initState();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Terms & Conditions"),
      body: Consumer<TermProvider>(builder: (context, value, child) {
        final data = value.termContent?.data;
        return value.isLoading ? Center(child: CircularProgressIndicator(),):SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 20.h),
            child: Column(
              children: [
                data == null ?Center(child: BahamasTextWidget(text: "No Data Found"),) :Html(data: data.description),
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
