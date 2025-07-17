import '../../../utils/app_imports.dart';
import '../provider/faq_provider.dart';

class FaqQuestionsScreen extends StatefulWidget {
  final String faqCategory;
  const FaqQuestionsScreen ({super.key,required this.faqCategory});

  @override
  State<FaqQuestionsScreen> createState() => _FaqQuestionsScreenState();
}

class _FaqQuestionsScreenState extends State<FaqQuestionsScreen> {
  @override
  void initState() {
    // TODO: implement initState
    final provider = Provider.of<FaqProvider>(context , listen : false);
    provider.fetchFaqQuestionList(widget.faqCategory);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Faq's"),
      body: Consumer<FaqProvider>(
        builder: (context, faqProvider, child) {
          final question = faqProvider.faqQuestionList?.faqQuestionList;
          return  Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Text(
                  widget.faqCategory,
                  style: GoogleFonts.montserrat(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0XFF0D0221),
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: question?.length ?? 0,
                  itemBuilder: (context, index) {
                    final questionData = question?[index];
                    return Container(

                      margin: const EdgeInsets.symmetric(horizontal: 5.0),
                      child: FaqExpansionTile(
                        question: questionData?.question ?? "",
                        answer: questionData?.answer ?? "",
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },

      ),
    );
  }
}

class FaqExpansionTile extends StatelessWidget {
  final String question;
  final String answer;
  const FaqExpansionTile({
    super.key,
    required this.question,
    required this.answer,
  });
  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      dense: true,
 initiallyExpanded: false,
 // childrenPadding: EdgeInsets.symmetric(horizontal: 15),
      title: BahamasTextWidget(
      text:   question,
          textAlign: TextAlign.start,
          fontSize: 12.sp,
          fontWeight: FontWeight.w700,
          color: AppColors.grey,
      ),
enabled: true,

      trailing: const Icon(Icons.keyboard_arrow_down),
      expandedAlignment: Alignment.centerLeft,
      children: [
        BahamasTextWidget(
          text:  answer,
          textAlign: TextAlign.start,
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.blackBlue,

        ),
      ],
    );
  }
}
