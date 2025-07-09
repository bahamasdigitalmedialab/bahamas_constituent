import 'package:bahamas_constituent/utils/app_imports.dart';



class SubmissionConfirmationScreen extends StatelessWidget {
 final  String issueTitleId;
  const SubmissionConfirmationScreen({super.key, required this.issueTitleId});

  @override
      // canPop: false,
      //  onPopInvokedWithResult: (didPop, result) {
      //    Navigator.popAndPushNamed(context, AppRoutes.issuesReported,);
      //
      //  },
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "",),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 80),
            Image.asset(AppAssets.doneButton,height: 100,width: 100),
            const SizedBox(height: 30),
            Text(
              "Thank You For Your\nSubmission!",
              textAlign: TextAlign.center,
              style: GoogleFonts.montserrat(
                fontSize: 28,
                fontWeight: FontWeight.w600,
                color: AppColors.black,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Your issue has been submitted.",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: AppColors.grey,
              ),
            ),
            const SizedBox(height: 5),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "Issue ID : ",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: AppColors.grey,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  TextSpan(
                    text: issueTitleId,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: AppColors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Text(
              "You Earned 10 Good Citizen Points!",
              textAlign: TextAlign.center,
              style: GoogleFonts.montserrat(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0XFF0D0221)
              ),
            ),
            const SizedBox(height: 40),
            BahamasButton(
              buttonText: "View Citizen Points",
              onTap: () {
                // Navigator.pop(context);
                Navigator.pushReplacementNamed(context, AppRoutes.issuesReported,);
              },
              buttonColor:Color(0XFF00778B),
              textColor: AppColors.white,
              height: 55,
              width: MediaQuery.of(context).size.width * 0.9,
              radius: BorderRadius.circular(25.0),
              textSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ],
        ),
      ),
    );
  }
}