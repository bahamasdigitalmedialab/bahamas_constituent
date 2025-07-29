import 'package:bahamas_constituent/screens/calender/pages/rate_screen.dart';
import 'package:bahamas_constituent/screens/health/pages/editThread.dart';
import 'package:bahamas_constituent/screens/health/pages/thread_list_screen.dart';
import 'package:bahamas_constituent/screens/manage_policy/pages/manage_policy_screen.dart';
import 'package:bahamas_constituent/screens/terms_and_policies/widgets/about_us_screen.dart';
import 'package:bahamas_constituent/utils/routes/routes.dart';
import 'package:flutter/cupertino.dart';
import '../../screens/access_bill_proposed/pages/bill_proposal_detail.dart';
import '../../screens/access_bill_proposed/pages/bill_proposed.dart';
import '../../screens/access_bill_proposed/widget/bill_propose_Screen.dart';
import '../../screens/access_forums/pages/access_forums_screen.dart';
import '../../screens/authentication/pages/account_created_successfully_screen.dart';
import '../../screens/authentication/pages/forgot_password_screen.dart';
import '../../screens/authentication/pages/set_password_screen.dart';
import '../../screens/authentication/pages/signin_screen.dart';
import '../../screens/authentication/pages/signup_screen.dart';
import '../../screens/authentication/pages/verify_otp_screen.dart';
import '../../screens/calender/pages/live_event_detail_screen.dart';
import '../../screens/calender/pages/review_screen.dart';
import '../../screens/calender/pages/rsvp_submit_screen.dart';
import '../../screens/event_calender/pages/completed_event_details_screen.dart';
import '../../screens/event_calender/pages/event_calender_screen.dart';
import '../../screens/event_calender/pages/location_picker_screen.dart';
import '../../screens/faqs/page/faq_question_screen.dart';
import '../../screens/health/pages/create_thread.dart';
import '../../screens/health/pages/reply_screen.dart';
import '../../screens/home/pages/dashboard_screen.dart';
import '../../screens/issues/pages/issue_detailed.dart';
import '../../screens/issues/pages/issues_reported.dart';
import '../../screens/issues/widget/submission.dart';
import '../../screens/manage_policy/pages/policy_details_screen.dart';
import '../../screens/massage/pages/blocked_user_screen.dart';
import '../../screens/mp_team/pages/add_member_screen.dart';
import '../../screens/my_profile/pages/edit_profile_screen.dart';
import '../../screens/my_profile/pages/my_profile_screen.dart';
import '../../screens/notification/notification_screen.dart';
import '../../screens/onBoarding/onBoarding.dart';
import '../../screens/polls_and_surveys/pages/add_new_poll_screen.dart';
import '../../screens/polls_and_surveys/pages/add_new_survey_screen.dart';
import '../../screens/polls_and_surveys/pages/edit_surveys_screen.dart';
import '../../screens/polls_and_surveys/pages/ownpoll_survey_screen.dart';
import '../../screens/polls_and_surveys/pages/polls_and_surveys_screen.dart';
import '../../screens/polls_and_surveys/pages/polls_download_screen.dart';
import '../../screens/polls_and_surveys/pages/polls_questions_screen.dart';
import '../../screens/polls_and_surveys/pages/survey_download_screen.dart';
import '../../screens/polls_and_surveys/pages/survey_questions_screen.dart';
import '../../screens/resourceCenter/pages/resource_centre.dart';
import '../../screens/resourceCenter/widget/resource_piker.dart';
import '../../screens/splash/splash.dart';
import '../../screens/terms_and_policies/terms_and_policies_screen.dart';
import '../../screens/terms_and_policies/widgets/privacy_policy_screen.dart';
import '../../screens/terms_and_policies/widgets/terms_and_condition_screen.dart';

class RouteManager {
  // RouteManager._();
  static Map<String, WidgetBuilder> getRoutes(RouteSettings settings) {
    final Object? args = settings.arguments;
return {
    AppRoutes.splash: (context) => const Splash(),
    AppRoutes.onBoarding: (context) => const OnBoarding(),
    AppRoutes.signup: (context) => const SignupScreen(),
    AppRoutes.signin: (context) => const SigninScreen(),
    AppRoutes.otpVerification: (context) {
      Map arguments = args as Map;
      return VerifyOtpScreen(
        email : arguments["email"],
        useFor : arguments["useFor"],
      );
    },
    AppRoutes.setPassword: (context) {
      Map arugments = args as Map;
      return  SetPasswordScreen(
        email: arugments["email"],
      );
    },
    AppRoutes.forgotPassword: (context) => const ForgotPasswordScreen(),
    AppRoutes.accountSuccessfully: (context) => const AccountSuccessfullyScreen(),
     AppRoutes.dashboard: (context) => const DashboardScreen(),
     AppRoutes.addMember: (context) => const AddMemberScreen(),
    AppRoutes.accessForums: (context) => const AccessForumsScreen(),
    AppRoutes.createThread: (context) {
      Map arguments = args as Map;
      return CreateNewThread(
        forumId : arguments["forumId"],
      );
    },

     AppRoutes.editThread: (context){
      Map arguments = args as Map;
      return   EditThreadScreen(
        threadId : arguments['threadId']
      );
     },
    AppRoutes.threadList: (context) {Map arguments = args as Map;return  ThreadListScreen(title : arguments["title"],forumID : arguments["forumID"],);
    },
     AppRoutes.threadReply: (context) {
      Map arguments = args as Map;
      return  ReplyScreen(
pageTitle: arguments['pageTitle'],
threadID: arguments['threadID'],
      );
     },
  /// Bill Proposed
     AppRoutes.billProposedScreen: (context) => const BillProposedScreen(),
     AppRoutes.proposeBillScreen: (context) => const ProposeBillScreen(),
  AppRoutes.billDetailScreen: (context) {
    Map arguments =  args as Map;
    return BillDetailScreen(
      issueId: arguments["issueId"],
    );
  },


     AppRoutes.issuesReported: (context) => const IssuesReportedScreen(),
     AppRoutes.issueDetailed: (context) {
      Map arguments =  args as Map;
      return IssueDetailedScreen(
        issueId: arguments["issueId"],
      );
     },
     AppRoutes.eventCalender: (context) => const EventCalenderScreen(),
     AppRoutes.rateScreen: (context) => const RateScreenPage(),
     AppRoutes.reviewScreen: (context){
      Map arguments = args as Map;
return ReviewScreen(
  eventId: arguments["eventId"],
);
     },
     AppRoutes.rsvpSubmitScreen: (context) {
      Map arguments = args as Map;
      return RsvpSubmitScreen(
eventId: arguments["eventId"],
      );
     },
     AppRoutes.liveEventDetailScreen: (context) {
      Map arguments = args as Map;
      return  LiveEventDetailScreen(eventId: arguments["eventId"],

      );
     },
     // AppRoutes.liveEventDetails: (context) {
     //  Map arguments = args as Map;
     //  return  LiveEventDetailsScreen(
     //    eventId: arguments["eventId"],
     //      );
     //
     // },
  AppRoutes.completedEventDetails: (context) {
      Map arguments = args as Map;
      return  CompletedEventDetailsScreen(
        eventId: arguments["eventId"],
      );

     },
     AppRoutes.submissionConfirmationScreen: (context) {
      Map arguments = args as Map;
      return SubmissionConfirmationScreen(
        issueTitleId : arguments['issueTitleId']
      );
     } ,





//// Resource Category
     AppRoutes.resourceCategoryList: (context) => ResourceCentre(),
  AppRoutes.resourcesList: (context) {
      Map argument = args as Map;
      return  ResourcePiker(
        category: argument["category"],

      );


  },



/// Faq's
     AppRoutes.faqQuestionsScreen: (context){
      Map argument = args as Map;
      return FaqQuestionsScreen(
        faqCategory: argument['faqCategory'],
      );
     } ,

//// Maps
     AppRoutes.mapPickerScreen: (context) => const MapPickerScreen(),


  /// Notification

    AppRoutes.notification: (context) => NotificationScreen(),

//// Profile

    AppRoutes.myProfile: (context) => const MyProfileScreen(),
    AppRoutes.editProfile: (context) =>  EditProfileScreen(),
//// Policy

    AppRoutes.policyListScreen: (context) =>  ManagePolicyScreen(),
    AppRoutes.policyDetailScreen: (context){
      Map argument = args as Map;
      return  PolicyDetailsScreen(
        policyId: argument["policyId"],
      );
    },


  AppRoutes.addNewPollScreen: (context) => AddNewPollScreen(),
  AppRoutes.ownPollsScreen: (context) => OwnPollsScreen(),
  AppRoutes.addNewSurveyScreen: (context) => const AddNewSurveyScreen(),
  AppRoutes.editSurveysScreen: (context){
    Map argument = args as Map;

      return  EditSurveysScreen(
        dataModel : argument['dataModel']
      );
  } ,
  AppRoutes.pollsAndSurveysScreen: (
      context) {
    Map argument = args as Map;

      return PollsAndSurveysScreen(
        initialIndex: argument['initialIndex'],
      );
  },
  // AppRoutes.createSurveyScreen: (context) => const CreateSurveyScreen(),
  // AppRoutes.createFeedbackScreen: (context) => CreateFeedbackScreen(),

  AppRoutes.surveyQuestionScreen: (context) {
    Map argument = args as Map;
    return SurveyQuestionScreen(
      pollSurveyId: argument['pollSurveyId'],
    );
  },
  AppRoutes.pollsQuestionScreen: (context) {
    Map argument = args as Map;
    return PollsQuestionScreen(
      pollSurveyId: argument['pollSurveyId'],
    );
  },
  AppRoutes.pollsDownloadScreen: (context) {
    Map argument = args as Map;
    return  PollsDownloadScreen(
      pollSurveyId: argument["pollSurveyId"],
    );
  },
  AppRoutes.surveyDownloadScreen: (context) => const SurveyDownloadScreen(),
    ///chat- message Screen
    AppRoutes.blockedUserScreen: (context) => const BlockedUserScreen(),
    ///Term and Policy
    AppRoutes.termsAndPoliciesScreen: (context) => const TermsAndPoliciesScreen(),
    AppRoutes.aboutUsScreen: (context) => const AboutUsScreen(),
    AppRoutes.termsAndConditionScreen: (context) => const TermsAndConditionScreen(),
    AppRoutes.privacyPolicyScreen: (context) => const PrivacyPolicyScreen(),

  };}
}
