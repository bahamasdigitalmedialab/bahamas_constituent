import 'package:bahamas_constituent/core/routes/routes.dart';
import 'package:flutter/cupertino.dart';

import '../../module/access_forums/pages/access_forums_screen.dart';
import '../../module/authentication/pages/account_created_successfully_screen.dart';
import '../../module/authentication/pages/forgot_password_screen.dart';
import '../../module/authentication/pages/set_password_screen.dart';
import '../../module/authentication/pages/signin_screen.dart';
import '../../module/authentication/pages/signup_screen.dart';
import '../../module/authentication/pages/verify_otp_screen.dart';
import '../../module/calender/pages/event_calender_screen.dart';
import '../../module/calender/pages/general_event_details.dart';
import '../../module/home/pages/bottom_sheet.dart';
import '../../module/issues/pages/issue_detailed.dart';
import '../../module/issues/pages/issues_reported.dart';
import '../../module/mp_team/pages/add_member_screen.dart';
import '../../module/onBoarding/onBoarding.dart';
import '../../module/splash/splash.dart';

class RouteManager {
  RouteManager._();
  static Map<String, Widget Function(BuildContext context)> routes = {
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
     AppRoutes.issuesReported: (context) => const IssuesReportedScreen(),
     AppRoutes.issueDetailed: (context) => const IssueDetailedScreen(),
     AppRoutes.eventCalender: (context) => const EventCalenderScreen(),
     AppRoutes.liveEventDetails: (context) => const GeneralEventDetails(),
  };
}
