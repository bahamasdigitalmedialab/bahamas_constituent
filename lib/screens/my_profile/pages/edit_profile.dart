import 'package:bahamas_constituent/components/Common_appbar.dart';
import 'package:bahamas_constituent/small-widgets/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../components/sizes_box.dart';
import '../../../small-widgets/app_colors.dart';
import '../provider/my_profile_provider.dart';
import '../widget/name_controller.dart';
import 'my_profile_screen.dart';


class EditProfile extends StatelessWidget {
  const EditProfile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final cameraProvider = Provider.of<MyProfileProvider>(context);
    double responsiveSize(double size) {
      return size * (screenWidth / 375);
    }

    return Scaffold(
      appBar: const CommonAppbar(title: 'My Profile'),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Align(
                  alignment: Alignment.center,
                  child: Consumer<MyProfileProvider>(
                    builder: (context, provider, child) {
                      return GestureDetector(
                        child: CircleAvatar(
                          maxRadius: responsiveSize(50),
                          backgroundImage: provider.image != null
                              ? FileImage(provider.image!)
                              : const AssetImage(AppAssets.user1) as ImageProvider, // Default
                        ),
                      );
                    },
                  ),
                ),
              ),
              hSizedBox,
              const BahamasTextWidget(
                text: "Esther Howard",
                fontSize: 19,
              ),
              const BahamasTextWidget(
                text: "esther.howard@gmail.com",
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.grey,
              ),
              const BahamasTextWidget(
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
                          '1,500',
                          style: TextStyle(
                            color: AppColors.black,
                            fontSize: responsiveSize(16),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 2),
                        Image.asset(
                          AppAssets.points,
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
              const NameContainer(),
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
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const MyProfileScreen()));
                },
                child:  Text(
                  'Edit Profile',
                  style: TextStyle(color: Colors.white, fontSize: 22,fontFamily: GoogleFonts.montserrat().fontFamily),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}