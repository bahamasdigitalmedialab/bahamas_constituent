import 'dart:developer';
import 'package:bahamas_constituent/utils/app_imports.dart';
import '../../../data/services/repository/event_repo.dart';
import '../models/feedbackCreate_model.dart';
import '../models/feedback_question_model.dart';

class FeedbackProvider with ChangeNotifier {

  final EventRepo eventRepo = EventRepo();

  final TextEditingController questionController = TextEditingController();
  final TextEditingController optionController = TextEditingController();
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(bool value){
    _isLoading = value;
    notifyListeners();
  }
  bool _isButtonLoading = false;
  bool get isButtonLoading => _isButtonLoading;
  setButtonLoading(bool value){
    _isButtonLoading = value;
    notifyListeners();
  }


  final List<FeedbackQuestionModel> _questions = [];
  late String _currentQuestion = "";
  late String _currentType = "single_choice";
  final List<String> _currentOptions = [];
  String get currentQuestion => _currentQuestion;
  String get currentType => _currentType;
  List<String> get currentOptions => _currentOptions;
  List<FeedbackQuestionModel> get questions => _questions;
  bool get hasQuestions => _questions.isNotEmpty;
  int get totalQuestions => _questions.length;


  Data? _completeFeedbackList;
  Data? get completeFeedbackList => _completeFeedbackList;

  void setQuestion(String value) {
    final option = questionController.text;

    if (option.isNotEmpty) {
      _currentQuestion = value;

      notifyListeners();
    }

    notifyListeners();
  }
  void setType(String value) {
    _currentType = value;
    notifyListeners();
  }
  void addOption() {
    final option = optionController.text;
    if (option.isNotEmpty) {
      _currentOptions.add(option);
      _questions.clear();
      optionController.clear();
      notifyListeners();
    }
  }
  void removeOption(int index) {
    _currentOptions.removeAt(index);
    notifyListeners();
  }
  void resetCurrentForm() {
    _currentQuestion = "";
    _currentOptions.clear();
   FocusManager.instance.primaryFocus?.unfocus();
    notifyListeners();
  }
  void resetQuestions() {
    questionController.clear();
    questions.clear();
    notifyListeners();
  }
  void addQuestionToList() {
    log("current quetion ==> $_currentQuestion");
    if (_currentQuestion.isEmpty) return;

    if ((_currentType == "single_choice" || _currentType == "multi_choice") &&
        _currentOptions.length < 2) {
      return;
    }

    final question = FeedbackQuestionModel(
      question: _currentQuestion,
      type: _currentType,
      options: [..._currentOptions],
    );

    _questions.add(question);
    resetCurrentForm();
    notifyListeners();
  }
  void clearAllQuestions() {
    _questions.clear();
    notifyListeners();
  }
  Map<dynamic, dynamic> userAnswers = {};
  Map<String, int?> selectedIndexes = {}; // For UI
  Map<String, String> selectedValues = {}; // For submission
  Future<void> submitFeedback(String eventId) async {
    // final eventRepo = EventRepository();
    final url =BhamasaApiConstant.submitEventFeedBack + eventId;
    if (userAnswers.isEmpty || userAnswers.values.length < 3) {
    Utils.toastMessage("Please Answer All Questions");
      return;
    }
else{
      // Utils.toastMessage("All Answers ${userAnswers.keys.length}");
      setButtonLoading(true);
        final List<Map<String, dynamic>> answers = [];
        _completeFeedbackList?.data1?.first.qna?.forEach((qna) {
          final questionId = qna.sId;
          final answer = userAnswers[questionId];
          if (answer == null) return; // skip unanswered questions
          dynamic questionType;
          if (qna.type == "single_choice" || qna.type == "yes_no") {
            questionType = answer.toString();
          } else if (qna.type == "multi_choice" && answer is List<dynamic>) {
            final options = qna.option ?? [];
            final selectedOptions =
            answer.map((index) => options[index]).toList();
            questionType = selectedOptions; // will be List<String>
          } else if (qna.type == "text") {
            questionType = answer.toString();
          }
          answers.add({
            "question_id": questionId,
            "answer": questionType,
          });
        });

        final body = {
          // "event_id": eventId,
          "answers": answers,
        };

        final response = await eventRepo.submitFeedBack(eventId, body);
log("this is response provider ==> ${response?.statusText}");
        if (response?.status && response?.statusText == "SUCCESS") {
          // Successfully submitted
          setButtonLoading(false);
          Utils.greenToastMessage("SuccessFully Submitted FeedBack");
          // Navigator.popAndPushNamed(NavigatorService.navigatorKey.currentContext!, AppRoutes.eventCalender);
          print("Feedback submitted successfully");
        } else if(response?.message== "You have already submit feedback for this event."){
          setButtonLoading(false);
          Utils.toastMessage("You have already submit feedback for this event.");

        }
        else {
          // Utils.toastMessage(response!.statusText);
          // setLoading(false);
          setButtonLoading(false);
          print("Failed to submit feedback: ${response?.statusText}");
        }
notifyListeners();
    }
  }
  Future<void> getFeedback(String eventId) async {
    setLoading(true);
    final response = await eventRepo.getFeedback(eventId);
    log("response code feedback ==> ${response?.status} and feedback message : ${response?.message}");
    if(response?.status || response?.statusText =="LIST"){
      setLoading(false);
_completeFeedbackList = Data.fromJson(response?.body["data"]);
    } else{
      Utils.toastMessage("Failed To Load FeedBack Questions");
      setLoading(false);
    }
notifyListeners();
  }
  // Future<void> createFeedback(BuildContext context) async {
  //   final eventRepo = EventRepository();
  //   setLoading(true);
  //   final response = await eventRepo.createFeedbackQuestion(_questions);
  //   if(response?.status == 200){
  //     setLoading(false);
  //     Navigator.pushNamed(navKey.currentContext!, AppRoutes.eventCalender);
  //   }
  //   setLoading(false);
  //
  // }
}