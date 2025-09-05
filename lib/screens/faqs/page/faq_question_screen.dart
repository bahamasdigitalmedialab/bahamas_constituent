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
WidgetsBinding.instance.addPostFrameCallback((timeStamp){
  final provider = Provider.of<FaqProvider>(context , listen : false);
  provider.fetchFaqQuestionList(widget.faqCategory);
},);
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
                    fontSize: 16.sp,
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
                    // return Container(
                    //
                    //   margin: const EdgeInsets.symmetric(horizontal: 5.0),
                    //   child: FaqExpansionTile(
                    //     question: questionData?.question ?? "",
                    //     answer: questionData?.answer ?? "",
                    //   ),
                    // );
                    return Container(

                      margin: const EdgeInsets.symmetric(horizontal: 5.0),
                      child: _ActionTile(
                        title: questionData?.question ?? "",
                        description: questionData?.answer ?? "",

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

@immutable
class _ActionTile  extends StatefulWidget {
  const _ActionTile(
      {required this.title, required this.description, });
  final String title;
  final String description;
  // final GestureTapCallback onTap;

  @override
  State<_ActionTile> createState() => _ActionTileState();
}

class _ActionTileState extends State<_ActionTile> {
  bool isAnswerVisible = false;

  toggleVisibility() {
    setState(() {
      isAnswerVisible = !isAnswerVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // margin: EdgeInsets.only(bottom: 5),
      // decoration: BoxDecoration(
      //   color: Colors.white,
      //   borderRadius: BorderRadius.circular(10), // Rounded corners
      //   boxShadow: [
      //     BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
      //   ],
      // ),
      child: Stack(
        children: [
          !isAnswerVisible
              ? const SizedBox()
              : Column(
            children: [
              SizedBox(
                height: 50,
              ),
              Padding(
                padding: EdgeInsets.all(isAnswerVisible ? 10 : 0),
                child:BahamasTextWidget(text: widget.description,
                  textAlign: TextAlign.start,
                  fontWeight: FontWeight.w500,
                ),
                // Text(
                //   widget.description,
                //   key: ValueKey(widget.description),
                //   style: GoogleFonts.montserrat(
                //     color: const Color(0xFF090909),
                //     fontSize: 14,
                //     fontWeight: FontWeight.w500,
                //   ),
                // ),
              ),
            ],
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10), // Rounded corners
              // boxShadow: [
              //   BoxShadow(
              //       color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
              // ],
            ),
            child: ListTile(
              onTap: toggleVisibility,
              minTileHeight: 50,
              title:BahamasTextWidget(text: widget.title,
              textAlign: TextAlign.start,
                fontWeight: FontWeight.w600,
              ),
              // Text(
              //   widget.title,
              //   style: GoogleFonts.montserrat(
              //     color: Color(0xFF090909),
              //     fontSize: 14,
              //     fontWeight: FontWeight.w500,
              //   ),
              // ),
              contentPadding: EdgeInsets.symmetric(horizontal: 10),
              trailing: isAnswerVisible
                  ? Icon(Icons.keyboard_arrow_up_rounded, size: 20)
                  : Icon(Icons.keyboard_arrow_down_rounded, size: 20),
            ),
          ),
        ],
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
