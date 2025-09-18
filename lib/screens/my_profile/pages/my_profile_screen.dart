import 'package:bahamas_constituent/screens/my_profile/provider/profile_provider.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../provider/my_profile_provider.dart';
import '../widget/name_controller.dart';


class MyProfileScreen extends StatelessWidget {
  const MyProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final cameraProvider = Provider.of<MyProfileProvider>(context);
    double responsiveSize(double size) {
      return size * (screenWidth / 375);
    }
    return Scaffold(
      appBar: const CommonAppbar(title: 'My Profile'),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Consumer<ProfileProvider>(
            builder:  (context, profileProvider, child) {
              final profileData = profileProvider.profile;
              return  Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Align(
                      alignment: Alignment.center,
                      child: GestureDetector(
                      child: ClipRRect(
                      borderRadius: BorderRadius.circular(100),
              child:CachedNetworkImage(imageUrl:profileData?.image ?? "",
              height: 100.sp,
              width: 100.sp,
              // height: screenHeight * 0.123,
              // width: screenWidth * 0.256,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
              height: 60,
              width: 60,
              color: Color(0xffEAF7FB),
              child: Icon(
              Icons.person,
              size: 40,
              color: AppColors.primary,
              ),
              ),
              errorWidget: (context, url, error) =>
              Container(
              height: 60,
              width: 60,
              color: Color(0xffEAF7FB),
              child: Icon(
              Icons.person,
              size: 40,
              color: AppColors.primary,
              ),
              )
              //     Image.asset(
              // AppAssets.user1,
              // height: screenHeight * 0.123,
              // width: screenWidth * 0.256,
              // fit: BoxFit.cover,
              // ) ,
              ),



              ),
              )

                    ),
                  ),
                  hSizedBox,
                   BahamasTextWidget(
                    text: profileData?.name ?? "",
                    fontSize: 19,
                  ),
                   BahamasTextWidget(
                    text: profileData?.email ?? "",
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.grey,
                  ),
                   BahamasTextWidget(
                    text: "Citizen points",
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.grey,
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Container(
                      height: MediaQuery.of(context).size.height * 0.047,
                      width: MediaQuery.of(context).size.width * 0.25 ,
                      decoration: BoxDecoration(
                        color: Colors.deepOrange.shade50,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0XFFE07819)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              profileData?.citizenPoints.toString() ?? "",
                              style: TextStyle(
                                color: AppColors.black,
                                fontSize: responsiveSize(16),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 2),
                            Image.asset(
                              AppAssets.points ?? "",
                              height: responsiveSize(24),
                              width: responsiveSize(24),
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(Icons.star, color: AppColors.white, size: responsiveSize(24));
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 47),
                   NameContainer(fullName: profileData?.name ?? "",
                   email:  profileData?.email ?? "",
                   gender:  profileData!.gender.isEmpty ?"Not Found" : profileData.gender,
dateofBirth: profileData.dob?.isEmpty ?? true ? "Not Found" :changeDateFormatDMYTSD(profileData.dob ?? ""),
interests:  profileData.interests.isEmpty ?["Not Found"] :profileData.interests,
// interests: ["HealthCare", "Education"],
// interests: ["HealthCare", "Education"],
                   ),
                  const SizedBox(height: 50),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25.0),
                      ),
                      fixedSize: Size(responsiveSize(346), responsiveSize(55)),
                      backgroundColor: const Color(0XFF00778B),
                    ),
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, AppRoutes.editProfile);
                    },
                    child:  Text(
                      'Edit Profile',
                      style: TextStyle(color: Colors.white, fontSize: 22,fontFamily: GoogleFonts.montserrat().fontFamily, fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              );
            },

          ),
        ),
      ),
    );
  }
}