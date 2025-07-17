import 'package:bahamas_constituent/comman/contituency/consituency_provider.dart';
import 'package:bahamas_constituent/comman/country/country_provider.dart';
import 'package:bahamas_constituent/screens/authentication/provider/otp_provider.dart';
import 'package:bahamas_constituent/screens/authentication/provider/signup_provider.dart';
import 'package:bahamas_constituent/screens/file_upload/provider/file_upload_provider.dart';
import 'package:bahamas_constituent/screens/home/provider/home_provider.dart';
import 'package:bahamas_constituent/screens/issues/provider/issue_provider.dart';
import 'package:bahamas_constituent/screens/manage_policy/provider/policy_provider.dart';
import 'package:bahamas_constituent/screens/massage/provider/chat_provider.dart';
import 'package:bahamas_constituent/screens/notification/providers/notification_provider.dart';
import 'package:bahamas_constituent/screens/terms_and_policies/provider/term_provider.dart';
import 'package:nested/nested.dart';
import 'package:provider/provider.dart';

import '../screens/access_bill_proposed/provider/bill_proposal_provider.dart';
import '../screens/access_forums/provider/access_forums_provider.dart';
import '../screens/access_forums/provider/thread_provider.dart';
import '../screens/authentication/provider/authentication_provider.dart';
import '../screens/authentication/provider/sigin_provider.dart';
import '../screens/change_password/provider/change_password_provider.dart';
import '../screens/event_calender/provider/calender_provider.dart';
import '../screens/event_calender/provider/event_provider.dart';
import '../screens/event_calender/provider/feedback_provider.dart';
import '../screens/faqs/provider/faq_provider.dart';
import '../screens/home/provider/dashboard_provider.dart';
import '../screens/mp_team/provider/mp_team_provider.dart';
import '../screens/my_profile/provider/my_profile_provider.dart';
import '../screens/my_profile/provider/profile_provider.dart';
import '../screens/onBoarding/provider/on_boarding_provider.dart';
import '../screens/polls_and_surveys/provider/polls_surveys_provider.dart';
import '../screens/resourceCenter/provider/resource_provider.dart';
import '../screens/splash/provider/splash_provider.dart';

class AppProvider {
  static final List<SingleChildWidget> appProviders = [
    ChangeNotifierProvider(create: (context) => SplashProvider()),
    ChangeNotifierProvider(create: (context) => OnBoardingProvider()),

    /// AuthProvider
    ChangeNotifierProvider(create: (context) => AuthenticationProvider()),
    ChangeNotifierProvider(create: (context) => SignUpProvider()),
    ChangeNotifierProvider(create: (context) => OtpProvider()),
    ChangeNotifierProvider(create: (context) => LoginProvider()),


    //Bill Proposed Provider
    ChangeNotifierProvider(create: (context) => BillProposalProvider()),

    ChangeNotifierProvider(create: (context) => ConstituencyProvider()),
    ChangeNotifierProvider(create: (context) => CountryProvider()),

    /// Home - DashBoard Provider
    ChangeNotifierProvider(create: (context) => HomeProvider()),
    ChangeNotifierProvider(create: (context) => DashboardProvider()),

    ChangeNotifierProvider(create: (context) => MpTeamProvider()),
    ChangeNotifierProvider(create: (context) => ChatProvider()),
    ChangeNotifierProvider(create: (context) => FileUploadProvider()),
    ChangeNotifierProvider(create: (context) => PollsAndSurveysProvider()),
    ChangeNotifierProvider(create: (context) => MyProfileProvider()),
    ChangeNotifierProvider(create: (context) => ChangePasswordProvider()),

    ///Term Provider
    ChangeNotifierProvider(create: (context) => TermProvider()),

    ///Faq Provider
    ChangeNotifierProvider(create: (context) => FaqProvider()),

    ///Notification Provider
    ChangeNotifierProvider(create: (context) => NotificationProvider()),

    ///Resource Provider
    ChangeNotifierProvider(create: (context) => ResourceProvider()),

    /// event Calender
    ChangeNotifierProvider(create: (context) => EventProvider()),
    ChangeNotifierProvider(create: (context) => CalenderProvider()),
    ChangeNotifierProvider(create: (context) => FeedbackProvider()),

    ///Forum Provider & Thread Provider
    ChangeNotifierProvider(create: (context) => AccessForumsProvider()),
    ChangeNotifierProvider(create: (context) => ThreadProvider()),

    ///Profile Provider
    ChangeNotifierProvider(create: (context) => ProfileProvider()),

    ///Policy Provider
    ChangeNotifierProvider(create: (context) => PolicyProvider()),

    /// Issue Reported
    ChangeNotifierProvider(create: (context) => IssueProvider()),
  ];
}
