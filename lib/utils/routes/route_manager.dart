import 'package:bahamas_constituent/screens/health/pages/health.dart';
import 'package:bahamas_constituent/screens/terms_and_policies/widgets/about_us_screen.dart';
import 'package:bahamas_constituent/utils/routes/routes.dart';
import 'package:flutter/cupertino.dart';
import '../../screens/access_forums/pages/access_forums_screen.dart';
import '../../screens/authentication/pages/account_created_successfully_screen.dart';
import '../../screens/authentication/pages/forgot_password_screen.dart';
import '../../screens/authentication/pages/set_password_screen.dart';
import '../../screens/authentication/pages/signin_screen.dart';
import '../../screens/authentication/pages/signup_screen.dart';
import '../../screens/authentication/pages/verify_otp_screen.dart';
import '../../screens/calender/pages/event_calender_screen.dart';
import '../../screens/calender/pages/general_event_details.dart';
import '../../screens/event_calender/pages/completed_event_details_screen.dart';
import '../../screens/event_calender/pages/event_calender_screen.dart';
import '../../screens/event_calender/pages/live_event_details_screen.dart';
import '../../screens/health/pages/reply_screen.dart';
import '../../screens/home/pages/bottom_sheet.dart';
import '../../screens/issues/pages/issue_detailed.dart';
import '../../screens/issues/pages/issues_reported.dart';
import '../../screens/issues/widget/submission.dart';
import '../../screens/mp_team/pages/add_member_screen.dart';
import '../../screens/onBoarding/onBoarding.dart';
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
    AppRoutes.otpVerification: (context) => const VerifyOtpScreen(),
    AppRoutes.setPassword: (context) => const SetPasswordScreen(),
    AppRoutes.forgotPassword: (context) => const ForgotPasswordScreen(),
    AppRoutes.accountSuccessfully: (context) => const AccountSuccessfullyScreen(),
     AppRoutes.dashboard: (context) => const BottomSheetScreen(),
     AppRoutes.addMember: (context) => const AddMemberScreen(),
    AppRoutes.accessForums: (context) => const AccessForumsScreen(),
    AppRoutes.threadList: (context) {
      Map arguments = args as Map;
      return  Health(
        title : arguments["title"],
        forumID : arguments["forumID"],
      );


    },
     AppRoutes.threadReply: (context) {
      Map arguments = args as Map;
      return  ReplyScreen(
pageTitle: arguments['pageTitle'],
threadID: arguments['threadID'],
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
     AppRoutes.liveEventDetails: (context) {
      Map arguments = args as Map;
      return  LiveEventDetailsScreen(
        eventId: arguments["eventId"],
      );

     },
  AppRoutes.completedEventDetails: (context) {
      Map arguments = args as Map;
      return  CompletedEventDetailsScreen(
        eventId: arguments["eventId"],
      );

     },
     AppRoutes.submissionConfirmationScreen: (context) => const SubmissionConfirmationScreen(),


    ///Term and Policy
    AppRoutes.termsAndPoliciesScreen: (context) => const TermsAndPoliciesScreen(),
    AppRoutes.aboutUsScreen: (context) => const AboutUsScreen(),
    AppRoutes.termsAndConditionScreen: (context) => const TermsAndConditionScreen(),
    AppRoutes.privacyPolicyScreen: (context) => const PrivacyPolicyScreen(),

  };}
}
