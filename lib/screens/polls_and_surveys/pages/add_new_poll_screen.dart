import 'dart:developer';
import '../../../utils/app_imports.dart';
import '../provider/polls_surveys_provider.dart';

class AddNewPollScreen extends StatefulWidget {
  bool isEdit;

  AddNewPollScreen({super.key, this.isEdit = false});

  @override
  State<AddNewPollScreen> createState() => _AddNewPollScreenState();
}

class _AddNewPollScreenState extends State<AddNewPollScreen> {
  final _formKeyPoll = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    final pollProvider = Provider.of<PollsAndSurveysProvider>(
      context,
      listen: false,
    );
    pollProvider.clearOptions();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // final provider = context.watch<PollsAndSurveysProvider>();
    // final provider = context.read<PollsAndSurveysProvider>();
    final Map<String, String> questionTypeMap = {
      "Single Choice": "SingleChoice",
      "Multiple Choice": "MultipleChoice",
      "Text": "Text",
    };
    DateTime? launchDate;
    DateTime closingDate = DateTime.now();
    return Scaffold(
      appBar: CommonAppbar(title: 'Add new poll'),
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.manual,
        child: Consumer<PollsAndSurveysProvider>(
          builder: (context, provider, child) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              child: Form(
                key: _formKeyPoll,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BahamasTextFormField(
                      controller: provider.pollNameController,
                      // isValidator: true,
                      label: "Poll Name",
                      hintText: "Enter poll Name",

                      // inputFormatters: [LengthLimitingTextInputFormatter(15)],
                    ),
                    BahamasTextFormField(
                      label: "Small Description",
                      hintText: "Enter small Description",
                      isValidator: true,

                      controller: provider.descriptionController,
                      maxLines: 5,
                      inputFormatters: [LengthLimitingTextInputFormatter(250)],
                      onChanged: (val) {
                        context
                            .read<PollsAndSurveysProvider>()
                            .descriptionMethodCall();
                      },
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 7.h,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Consumer<PollsAndSurveysProvider>(
                        builder:
                            (BuildContext context, controller, Widget? child) =>
                                Text(
                                  "${controller.textCount}/250",
                                  style: GoogleFonts.montserrat(
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.grey,
                                  ),
                                ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    BahamasTextWidget(
                      text: "Select Question Type",
                      color: AppColors.blackBlue,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: 10.h),
                    Consumer<PollsAndSurveysProvider>(
                      builder: (
                        BuildContext context,
                        controller,
                        Widget? child,
                      ) {
                        return Container(
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.4),
                                blurRadius: 4,
                                offset: Offset(0, 0),
                              ),
                            ],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 15.w),
                            child: DropdownButton(
                              hint: Text('Question Types'),
                              isExpanded: true,
                              underline: const SizedBox(),
                              value:
                                  controller.questionType != null
                                      ? questionTypeMap.entries
                                          .firstWhere(
                                            (entry) =>
                                                entry.value ==
                                                controller.questionType,
                                          )
                                          .key
                                      : null, // display key instead of API value
                              icon: Icon(
                                Icons.keyboard_arrow_down_outlined,
                                color: AppColors.blackBlue,
                                size: 27.r,
                              ),
                              items:
                                  questionTypeMap.keys.map((label) {
                                    return DropdownMenuItem(
                                      value: label,
                                      child: Text(
                                        label,
                                        style: GoogleFonts.montserrat(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.blackBlue,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                              onChanged: (value) {
                                if (value != null) {
                                  log("Selected (UI): $value");
                                  log(
                                    "Selected (API): ${questionTypeMap[value]}",
                                  );

                                  controller.changeQueType(
                                    questionTypeMap[value]!,
                                  );
                                }
                              },
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 20.h),
                    if (provider.questionType != "Text")
                      Consumer<PollsAndSurveysProvider>(
                        builder: (context, pollsAndSurveysProvider, child) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  BahamasTextWidget(
                                    text: "Add Questions",
                                    color: AppColors.blackBlue,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  InkWell(
                                    onTap: () {
                                      if (provider.questionController.text
                                          .trim()
                                          .isEmpty) {
                                        Utils.toastMessage(
                                          "Please enter a question",
                                        );
                                        return;
                                      }

                                      if (provider.questionType != "FreeText" &&
                                          provider.options.length < 2) {
                                        Utils.toastMessage(
                                          "Please add at least two options",
                                        );
                                        return;
                                      }

                                      // provider.questions.clear();

                                      final questionId =
                                          DateTime.now().millisecondsSinceEpoch
                                              .toString();

                                      final newQuestion = CreatedPollQuestion(
                                        id: questionId,
                                        text: provider.questionController.text,
                                        type:
                                            provider.questionType ??
                                            "SingleChoice",
                                        options: provider.options,
                                      );
                                      log(
                                        "this is new question ==> $newQuestion",
                                      );
                                      pollsAndSurveysProvider.addQuestion(
                                        newQuestion,
                                      );

                                      pollsAndSurveysProvider.questionController
                                          .clear();
                                        pollsAndSurveysProvider.optionsClear();
                                      pollsAndSurveysProvider.setQuestionType(
                                        "SingleChoice",
                                      );
                                      // provider.addOption(provider.optionController.text.trim());
                                      // provider.optionController.clear();
                                      // provider.questionController.clear();
                                      // provider.clearOptions();
                                      // provider.setQuestionType("SingleChoice");
                                      // context.read<PolicyProvider>().add();
                                    },
                                    child: Image.asset(
                                      AppAssets.iconAddPrimaryColor,
                                      height: 24.h,
                                      width: 24.h,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10.h),

                              BahamasTextFormField(
                                controller: provider.questionController,
                                isValidator: false,
                                hintText: "Add question",
                              ),
                              SizedBox(height: 10.h),

                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  BahamasTextWidget(
                                    text: "Add Options",
                                    color: AppColors.blackBlue,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  InkWell(
                                    onTap: () {
                                      if (provider.optionController.text
                                          .trim()
                                          .isEmpty) {
                                        Utils.greenToastMessage(
                                          "Please enter a option",
                                        );
                                        return;
                                      }
                                      provider.addOption(
                                        provider.optionController.text.trim(),
                                      );
                                      provider.optionController.clear();

                                      // context.read<PolicyProvider>().add();
                                    },
                                    child: Image.asset(
                                      AppAssets.iconAddPrimaryColor,
                                      height: 24.h,
                                      width: 24.h,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10.h),
                              BahamasTextFormField(
                                isValidator: false,
                                controller: provider.optionController,
                                hintText: "Option",
                              ),

                              // Row(crossAxisAlignment: CrossAxisAlignment.center,
                              //   children: [
                              //     Expanded(
                              //       child: BahamasTextFormField(
                              //         isValidator: false,
                              //         controller: provider.optionController,
                              //         hintText: "Option",
                              //         label: "Add Option",
                              //       ),
                              //     ),
                              //     IconButton(
                              //       icon: Icon(Icons.add_circle_outline, color: AppColors.primary),
                              //       onPressed: () {
                              //         provider.addOption(provider.optionController.text.trim());
                              //         provider.optionController.clear();
                              //       },
                              //     ),
                              //   ],
                              // ),
                              Wrap(
                                spacing: 8,
                                children:
                                    provider.options.asMap().entries.map((
                                      entry,
                                    ) {
                                      int index = entry.key;
                                      String option = entry.value;
                                      return Chip(
                                        label: Text(option),
                                        onDeleted:
                                            () => provider.removeOption(index),
                                      );
                                    }).toList(),
                              ),
                            ],
                          );
                        },
                      ),
                    if (provider.questionType == "Text")
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              BahamasTextWidget(
                                text: "Add Questions",

                                color: AppColors.blackBlue,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                              ),
                              InkWell(
                                onTap: () {
                                  if (provider.questionController.text
                                      .trim()
                                      .isEmpty) {
                                    Utils.toastMessage(
                                      "Please enter a question",
                                    );
                                    return;
                                  } else {
                                    final questionId =
                                        DateTime.now().millisecondsSinceEpoch
                                            .toString();

                                    final newQuestion = CreatedPollQuestion(
                                      id: questionId,
                                      text: provider.questionController.text,
                                      type:
                                          provider.questionType ??
                                          "SingleChoice",
                                    );
                                    log(
                                      "this is new question ==> $newQuestion",
                                    );
                                    provider.addQuestion(newQuestion);
                                  }
                                  //
                                  // if (provider.questionType != "FreeText" && provider.options.length < 2) {
                                  //   Utils.toastMessage("Please add at least two options");
                                  //   return;
                                  // }
                                  // context.read<PolicyProvider>().add();
                                },
                                child: Image.asset(
                                  AppAssets.iconAddPrimaryColor,
                                  height: 24.h,
                                  width: 24.h,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10.h),
                          BahamasTextFormField(
                            isValidator: false,
                            controller: provider.questionController,
                            hintText: "Add question",
                          ),
                          SizedBox(height: 10.h),
                        ],
                      ),

                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     BahamasTextWidget(text: "Add Questions", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                    //     InkWell(
                    //         onTap: () {
                    //           context.read<PolicyProvider>().add();
                    //         },
                    //         child: Image.asset(AppAssets.iconAddPrimaryColor, height: 24.h, width: 24.h))
                    //   ],
                    // ),
                    // SizedBox(height: 10.h),
                    // BahamasTextFormField(
                    //   hintText: "Add question",
                    // ),
                    Consumer<PollsAndSurveysProvider>(
                      builder: (context, provider, _) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children:
                              provider.questions.map((question) {
                                return Container(
                                  padding: EdgeInsets.all(10.r),
                                  margin: EdgeInsets.only(bottom: 20.h),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.2),
                                        blurRadius: 4,
                                        offset: Offset(0, 0),
                                      ),
                                    ],
                                    borderRadius: BorderRadius.circular(12),
                                  ),

                                  child: Padding(
                                    padding: EdgeInsets.all(16.w),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Align(
                                          alignment: Alignment.topRight,
                                          child: InkWell(
                                            onTap: () {
                                              provider.removeQuestion(
                                                question.id,
                                              );
                                            },
                                            child: Icon(Icons.cancel_outlined),
                                          ),
                                        ),
                                        Text(
                                          "Q: ${question.text}",
                                          style: TextStyle(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(height: 10.h),

                                        if (question.type == "FreeText")
                                          TextFormField(
                                            readOnly: true,
                                            maxLines: 4,
                                            decoration: InputDecoration(
                                              hintText:
                                                  "User will write here...",
                                              border: OutlineInputBorder(),
                                            ),
                                          ),

                                        if (question.type != "FreeText")
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Options:",
                                                style: TextStyle(
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              SizedBox(height: 8.h),
                                              Wrap(
                                                spacing: 8,
                                                children:
                                                    question.options
                                                        .map(
                                                          (option) => Chip(
                                                            label: Text(option),
                                                          ),
                                                        )
                                                        .toList(),
                                              ),
                                            ],
                                          ),
                                      ],
                                    ),
                                  ),
                                );
                              }).toList(),
                        );
                      },
                    ),
                    Row(
                      children: [
                        /// Launch Date
                        // Launch Date
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              BahamasTextFormField(
                                readOnly: true,
                                label: "Launch Date",
                                isValidator: false,
                                hintText:
                                    provider.launchDate.isNotEmpty
                                        ? provider.launchDate
                                        : "Start",
                                ontap: () async {
                                  final selectedDate = await showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime.now(),
                                    lastDate: DateTime(2030),
                                  );
                                  if (selectedDate != null) {
                                    provider.setLaunchDate(
                                      changeDateYMD(selectedDate.toString()),
                                    );
                                    provider.setLaunchDateError(
                                      null,
                                    ); // clear error when valid
                                  }
                                },
                                suffixIcon: Padding(
                                  padding: EdgeInsets.all(12.r),
                                  child: Image.asset(
                                    AppAssets.iconClock,
                                    height: 20.h,
                                    width: 20.w,
                                  ),
                                ),
                              ),
                              if (provider.launchDateError != null)
                                Padding(
                                  padding: EdgeInsets.only(top: 4.h),
                                  child: Text(
                                    provider.launchDateError!,
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        SizedBox(width: 10.w),

                        /// Closing Date
                        /// Closing Date
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              BahamasTextFormField(
                                label: "Closing Date",
                                readOnly: true,
                                isValidator: false,
                                hintText:
                                    provider.closingDate.isNotEmpty
                                        ? provider.closingDate
                                        : "End",
                                ontap: () async {
                                  DateTime minDate;
                                  if (provider.launchDate.isNotEmpty) {
                                    minDate =
                                        DateTime.tryParse(
                                          provider.launchDate,
                                        ) ??
                                        DateTime.now();
                                  } else {
                                    minDate = DateTime.now();
                                  }

                                  final initialDate =
                                      (provider.closingDate.isNotEmpty)
                                          ? DateTime.tryParse(
                                                provider.closingDate,
                                              ) ??
                                              minDate
                                          : minDate;

                                  final selectedDate = await showDatePicker(
                                    context: context,
                                    initialDate:
                                        initialDate.isBefore(minDate)
                                            ? minDate
                                            : initialDate,
                                    firstDate: minDate,
                                    lastDate: DateTime(2030),
                                  );

                                  if (selectedDate != null) {
                                    provider.setClosingDate(
                                      changeDateYMD(selectedDate.toString()),
                                    );
                                    provider.setClosingDateError(
                                      null,
                                    ); // clear error when valid
                                  }
                                },
                                suffixIcon: Padding(
                                  padding: EdgeInsets.all(12.r),
                                  child: Image.asset(
                                    AppAssets.iconClock,
                                    height: 20.h,
                                    width: 20.w,
                                  ),
                                ),
                              ),
                              if (provider.closingDateError != null)
                                Padding(
                                  padding: EdgeInsets.only(top: 4.h),
                                  child: Text(
                                    provider.closingDateError!,
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    BahamasTextWidget(
                      text: "Show Results",
                      color: AppColors.blackBlue,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: 10.h),
                    Consumer<PollsAndSurveysProvider>(
                      builder: (
                        BuildContext context,
                        controller,
                        Widget? child,
                      ) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.4),
                                    blurRadius: 4,
                                    offset: Offset(0, 0),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 15.w),
                                child: DropdownButton(
                                  hint: Text('Select Value'),
                                  isExpanded: true,
                                  underline: SizedBox(),
                                  value: controller.selectResult,
                                  icon: Icon(
                                    Icons.keyboard_arrow_down_outlined,
                                    color: AppColors.blackBlue,
                                    size: 27.r,
                                  ),
                                  items:
                                      controller.resultList.map((area) {
                                        return DropdownMenuItem(
                                          value: area,
                                          child: Text(
                                            area.toString(),
                                            style: GoogleFonts.montserrat(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.blackBlue,
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                  onChanged: (value) {
                                    controller.checkResult(
                                      (value ?? "").toString(),
                                    );
                                    controller.setResultError(
                                      null,
                                    ); // clear error when valid
                                  },
                                ),
                              ),
                            ),
                            if (controller.resultError != null)
                              Padding(
                                padding: EdgeInsets.only(top: 4.h),
                                child: Text(
                                  controller.resultError!,
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                    SizedBox(height: 30.h),
                    provider.buttonLoading
                        ? Center(child: CircularProgressIndicator())
                        : BahamasButton(
                          textStyle: GoogleFonts.montserrat(
                            color: AppColors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 16.sp,
                          ),
                          radius: BorderRadius.circular(100.r),
                          onTap: () {
                            bool isValid = true;
                            _formKeyPoll.currentState!.validate();
                            if (provider.launchDate.isEmpty) {
                              provider.setLaunchDateError(
                                "Please select launch date",
                              );
                              isValid = false;
                            }
                            if (provider.closingDate.isEmpty) {
                              provider.setClosingDateError(
                                "Please select closing date",
                              );
                              isValid = false;
                            }
                            if (provider.selectResult == null ||
                                provider.selectResult!.isEmpty) {
                              provider.setResultError(
                                "Please select result option",
                              );
                              isValid = false;
                            }
                            if (isValid) {
                              provider.createPoll("Polls");
                            }
                            // if (_formKeyPoll.currentState!.validate()) {
                            //   provider.createPoll("Polls");
                            // }
                            // provider.valiator() ?Utils.greentoastMessage("Validate") : ("Not Validate");
                          },
                          buttonText: 'Launch',
                        ),
                    SizedBox(height: 40.h),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
