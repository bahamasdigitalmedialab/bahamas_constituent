
class BhamasaApiConstant {
  static String BASE_URL = "http://103.189.173.7:7200/api/";
  static String BASE_URL_DOMAIN = "";

  final imageBaseUrl =
      "https://api-ap-south-mum-1.openstack.acecloudhosting.com:8080/invent-colab-obj-bucket/";



  /// faq's
  static final faqCategoryListApi = "${BASE_URL}constituent/faq/category-list";
  static final faqQuestionListApi = "${BASE_URL}constituent/faq/faq-by-category";

  /// Resource Center
  static final resouceCategoryListApi = "${BASE_URL}constituent/resource-centre/category-list";
  static final resourceDetailApi = "${BASE_URL}constituent/resource-centre/list-by-category";



  /// Event
  static final submitEventFeedBack = "${BASE_URL}constituent/event/submit-feedback/";
  static final getRsvpList = "${BASE_URL}constituent/event/RSVP-list/";

  //Polls & Survey endpoints
  static final ownPollApiList = "${BASE_URL}constituent/polls-surveys/list?Own=true";
  static final pollsSurveyListApi = "${BASE_URL}constituent/polls-surveys/list?type=";
  static final createPollApi = "${BASE_URL}constituent/polls-surveys/create";
  static final editPollSurveyApi = "${BASE_URL}constituent/polls-surveys/create/";
  static final changeStatusPollSurveyApi = "${BASE_URL}constituent/polls-surveys/status-change/";
  static final deletePollSurveyApi = "${BASE_URL}constituent/polls-surveys/delete/";
  static final pollSurveyQuestionListApi = "${BASE_URL}constituent/polls-surveys/questions-list/";
  static final pollResultApi = "${BASE_URL}constituent/polls-surveys/question-options-average/";
  static final submitQnaResponseApi = "${BASE_URL}constituent/polls-surveys/submit-response/";


  // Auth Endpoints
  static final loginApiUrl = "${BASE_URL}constituent/auth/login";
  static final signUpApiUrl = "${BASE_URL}constituent/auth/sign-up";
  static final socialLogin = "";
  static final resetpasswordApiUrl = "${BASE_URL}constituent/auth/reset-password";
  static final changepasswordApiUrl = "${BASE_URL}constituent/auth/change-password";
  static final forgetpasswordApiUrl = "app/auth/forget-password";
  static final verifyotpApiUrl = "${BASE_URL}constituent/auth/send-otp";
  static final reSendOtpVerify = "app/auth/resend-otp";
  // home data and Dashboard endpoint
  static final getHomeData = "${BASE_URL}constituent/home/list?date=";
  static final getprofile = "${BASE_URL}mp/auth/get-profile";
  static final updateStudentProfile = "app/user/update-profile";

  /// Mp Team
  static final mpteamListApi = "${BASE_URL}constituent/mp-team/list";

  /// Policy
  static final getPolicyList = "${BASE_URL}constituent/policy/list";
  static final getPolicyDetail = "${BASE_URL}constituent/policy/view/";

  /// Forum
  static final getForumListApi = "${BASE_URL}constituent/forum/list";

  // Issue Reported
  static final fetchIssueListApi = "${BASE_URL}constituent/issue-reported/list";
  static final fetchIssueDetailApi = "${BASE_URL}constituent/issue-reported/view/";
  static final createNewIssue = "${BASE_URL}constituent/issue-reported/create";

  //Bill Proposed
  static final ProposeNewBillApi = "${BASE_URL}constituent/bill-propose/create";
  static final billProposalListApi = "${BASE_URL}constituent/bill-propose/list";
  static final billProposalDetailApi = "${BASE_URL}constituent/bill-propose/view/";
  static final changeProposalStatusApi =
      "${BASE_URL}constituent/bill-propose/change-stage/";
  static final assignProposalApi =
      "${BASE_URL}mp/bill-propose/assign-bill-propose/";

/// Get Profile
  static final fetchProfileApi = "${BASE_URL}constituent/auth/get-profile";
  static final updateProfile = "${BASE_URL}constituent/auth/update-profile";

  
  //calender - Event endpoints
  static final eventList = "${BASE_URL}constituent/event/list?";
  static final eventDetail = "${BASE_URL}constituent/event/view/";
  static final submitRsvp = "${BASE_URL}constituent/event/submit-rsvp/";
  static final joinLiveEvent = "${BASE_URL}constituent/event/join-event";
  static final createEvent = "${BASE_URL}constituent/event/add-edit";
  static final createFeedBackQuestion = "${BASE_URL}constituent/event/create-feedback";
  static final eventCategoryList = "${BASE_URL}common/category-list";
  static final getFeedBackQuestion = "${BASE_URL}constituent/event/get-feedback/";
  static final getCategoryList = "${BASE_URL}common/category-list";


  //forum endpoints
  static final accessFormList = "${BASE_URL}constituent/forum/list";
  static final threadList = "${BASE_URL}constituent/forum/thread-list/";
  static final threadDetail = "${BASE_URL}constituent/forum/thread-view/";
  static final editThread = "${BASE_URL}constituent/forum/thread-add-edit/";
  static final deleteThread = "${BASE_URL}constituent/forum/thread-delete/";

  //comments Section
  static final commentOnThread = "${BASE_URL}constituent/forum/comment-add-edit/";
  static final deleteComment = "${BASE_URL}constituent/forum/comment-delete/";
  static final addThread = "${BASE_URL}constituent/forum/thread-add-edit/";
  static final editComment = "${BASE_URL}constituent/forum/comment-add-edit/";
  static final threadWithComment = "${BASE_URL}constituent/forum/thread-with-comments/";

  //Issue report Endpoints
  static final issueReportList = "${BASE_URL}mp/issue-reported/list";
  static final issueReportDetail = "${BASE_URL}mp/issue-reported/view/";
  static final changeIssueStatus = "${BASE_URL}mp/issue-reported/change-stage/";
  static final assignIssue = "${BASE_URL}mp/issue-reported/assign-issue/";

  //Send and verify Otp
  static final sendOtpApi = "${BASE_URL}constituent/auth/send-otp";
  static final verifyOtpApi = "${BASE_URL}constituent/auth/verify-otp";
  static final resetPassword = "${BASE_URL}constituent/auth/reset-password";
  static final mpTeamList = "${BASE_URL}constituent/mp-team/list";
  static final deleteMpTeamMember = "${BASE_URL}constituent/mp-team/delete/";
  static final memberStatusChange = "${BASE_URL}constituent/mp-team/status-change/";
  static final addEditMpTeam = "${BASE_URL}constituent/mp-team/add-edit/";
  static final editMpTeam = "${BASE_URL}constituent/mp-team/add-edit/";

  ///term and Policy
  static final termContent = "${BASE_URL}common/content/";




  static final addStudent = "app/students/add";
  static final changePassword = "app/user/change-password";
  static final getStudentsList = "app/students/list";
  static final deleteStudent = "app/students/delete-account";
  static final updateParentProfile = "app/user/update-parent-profile";
  static final studentCreateUpdateProfile = "app/user/update-profile";
  static final occupationApiEndPoint = "app/common/occupation";
  static final deleteAccount = "app/user/delete-account";

  static final occupationGetApi = "app/common/occupation";
  static final notificationGetApi = "${BASE_URL}constituent/notification/all-list";
  static final readAllNotificationGetApi = "${BASE_URL}constituent/notification/read/";
  static final unReadAllNotificationGetApi = "${BASE_URL}constituent/notification/unread/";
  static final deleteNotificationGetApi = "${BASE_URL}constituent/notification/delete/";
  static final turnOnOffApiPostApi = "${BASE_URL}constituent/notification/turn-on-off";
  static final readNotificationPutApi =
      "app/notification/read-notification?notificationId=";
  static final notificationDeleteApi =
      "app/notification/delete-notification?notificationId=";


  //get constituency-list
  static final constituencyListApi = "${BASE_URL}common/constituency-list";
  //get country-list
  static final countryListApi = "${BASE_URL}common/country-list";
  static final stateListByCountryApi = "${BASE_URL}common/state/";
  static final cityListByStateApi = "${BASE_URL}common/city/";
  // here 101 is the country of india
  static final stateGetApi = "app/common/state/101";
  static final cityGetApi = "app/common/city/";
  static final standardGetApi = "app/common/standard?schoolId=";
  static final schoolGetApi = "app/common/schools";
  static final streamGetApi = "app/common/stream";
  static final sectionGetApi = "app/common/section";
  static final uploadImage = "${BASE_URL}common/file-upload";
  static final getTamnnaReport = "app/studentsDetail/tammanna";
  static final getSocialReport = "app/studentsDetail/socialReport";
  static final getPeerReport = "app/studentsDetail/classMateReport";
  static final getPCMReport = "app/studentsDetail/pcmReport";
  static final getUniversityReport = "app/studentsDetail/universityReport";
  static final getHealthReport = "app/studentsDetail/healthReport";
  static final getSubjectReport = "app/studentsDetail/subjectReport";
  static final getCourseReport = "app/studentsDetail/courseReport";
  static final getTeacherReport = "app/studentsDetail/teacherReport";
  static final getMCMFReport = "app/studentsDetail/mcmf";
  static final mcmfSkills = "app/studentsDetail/mcmf/improve-skill";
  static final getDMITReport = "app/studentsDetail/dmit";
  static final getPrizeList = "app/prize/list";
  static final redeemPrize = "app/prize/redeem";
  static final getSubjectList = "app/subject/list";
  static final favouriteSubject = "app/subject/like";
  static final getMentorClubList = "app/club/list";
  static final joinClub = "app/club/join";
  static final getUniversity = "app/university/list";
  static final getUniversityCourse = "app/university/list";
  static final likeUniversity = "app/university/like";
  static final getCoursesDegrees = "app/course/list";

  static final likeCourses = "app/course/like";
  static final universityCourses = "app/course/university";
  static final getIndustries = "app/industry/list";
  static final likeIndustries = "app/industry/like";
  static final getSessions = "app/session/list";
  static final getExpert = "app/common/expert-list";
  static final getExpertSessions = "app/common/expert-session";
  static final enrollWantAgain = "app/session/enroll";
  static final joinLive = "app/session/join";
  static final sdtReport = "app/studentsDetail/sdt";
  static final mbtiReport = "app/studentsDetail/mbti";
  static final tour = "app/tour/list";
  static final studentInfo = "app/students/info";
  static final studentEntityUpdate = "app/students/info";
  static final videos = "app/video/list";
  static final news = "app/news/list";
  static final tourInterest = "app/tour/interest";
  static final futureSkills = "app/studentsDetail/futureSkills";
  static final financialReport = "app/studentsDetail/financialReport";
  static final rankBoardList = "app/studentRank/list";
  static final classRankList = "app/studentRank/classRank";
  static final videoLike = "app/video/like";
  static final event = "app/event/list";
  static final eventEnroll = "app/event/like";
  static final contactUs = "app/common/contact-us";
  static final notificationToggle = "app/user/notification-toggle";
  static final meetingQuery = "app/meeting/createMeetingQuery";
  static final schoolInvitation = "app/invitation/createSchoolInvitation";
  static final inviteFriend = "common/app-links";
  static final confirmAssignMeetingDate = "app/meeting/getStudentMeetingAssignDate";
  static final newsLikeDislike = "app/news/likeDislike";
  static final dashboard = "app/students/dashboard";
  static final subjectDescription = "app/subject/description";
  static final representative = "app/students/representative-list";
  static final mentorChat = "app/club/clubChat";
  static final newsCategory = "app/common/news-category-list";
  static final videoCategory = "app/common/video-category-list";
  static final newsCategoryFilter = "app/news/newsCategory-list";
  static final quizSubmission = "app/session/submit-test";
  static final socketURL = "http://45.198.13.225:9800";
}