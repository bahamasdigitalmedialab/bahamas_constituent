import 'dart:developer';

import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:bahamas_constituent/utils/app_imports.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';

import '../../../components/bahamas_dropdown.dart';

import '../provider/profile_provider.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKeyProfile = GlobalKey<FormState>();
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final profileProvider = Provider.of<ProfileProvider>(
        context,
        listen: false,
      );
      profileProvider.fetchProfile();
      profileProvider.setProfileFields();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    DateTime selectedDate = DateTime.now();
    final List<String> types = ["Male", "Female", "Other"];
    return Scaffold(
      appBar: CommonAppbar(title: "Edit Profile"),
      body: Consumer<ProfileProvider>(
        builder: (context, profileProvider, child) {
          final profileData = profileProvider.profile;
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.04,
                vertical: screenHeight * 0.024,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: SizedBox(
                      height: 100.sp,
                      width: 100.sp,
                      child: Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: CachedNetworkImage(
                              imageUrl: profileData?.image ?? "",
                              height: 100,
                              width: 100,
                              // height: screenHeight * 0.123,
                              // width: screenWidth * 0.256,
                              fit: BoxFit.cover,
                              placeholder:
                                  (context, url) => Container(
                                    height: 60,
                                    width: 60,
                                    color: Color(0xffEAF7FB),
                                    child: Icon(
                                      Icons.person,
                                      size: 40,
                                      color: AppColors.primary,
                                    ),
                                  ),
                              errorWidget:
                                  (context, url, error) => Container(
                                    height: 60,
                                    width: 60,
                                    color: Color(0xffEAF7FB),
                                    child: Icon(
                                      Icons.person,
                                      size: 40,
                                      color: AppColors.primary,
                                    ),
                                  ),
                              //     Image.asset(
                              //   AppAssets.user1,
                              //   height: screenHeight * 0.123,
                              //   width: screenWidth * 0.256,
                              //   fit: BoxFit.cover,
                              // ) ,
                            ),
                          ),
                          Positioned(
                            right: 0,
                            bottom: 4,
                            child: InkWell(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      contentPadding: EdgeInsets.symmetric(
                                        horizontal: 15..w,
                                        vertical: 30.h,
                                      ),
                                      backgroundColor: AppColors.white,
                                      content: SizedBox(
                                        height: 130.h,
                                        child: Column(
                                          children: [
                                            InkWell(
                                              onTap: () {
                                                // issueProvider.pickImage(ImageSource.camera);
                                                profileProvider.getImageCamera(
                                                  context,
                                                );
                                                // controller.getImageCamera(context);
                                                Navigator.pop(context);
                                              },
                                              child: Container(
                                                height: 55.h,
                                                width: double.infinity,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        10.r,
                                                      ),
                                                  color: AppColors.primary,
                                                  border: Border.all(
                                                    color: AppColors.grey,
                                                  ),
                                                ),
                                                child: Center(
                                                  child: BahamasTextWidget(
                                                    text: "Camera",
                                                    fontSize: 15.sp,
                                                    fontWeight: FontWeight.w700,
                                                    color: AppColors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 20.h),
                                            InkWell(
                                              onTap: () {
                                                // issueProvider.pickImage(ImageSource.gallery);
                                                Navigator.pop(context);
                                                profileProvider.getImageGallery(
                                                  context,
                                                );
                                                // controller.getImageGallery(context);
                                              },
                                              child: Container(
                                                height: 55.h,
                                                width: double.infinity,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        10.r,
                                                      ),
                                                  color: AppColors.primary,
                                                  border: Border.all(
                                                    color: AppColors.grey,
                                                  ),
                                                ),
                                                child: Center(
                                                  child: BahamasTextWidget(
                                                    text: "Gallery",
                                                    fontSize: 15.sp,
                                                    fontWeight: FontWeight.w700,
                                                    color: AppColors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                );
                                // showModalBottomSheet(
                                //   context: context,
                                //   builder: (context) {
                                //     return ListView(
                                //       shrinkWrap: true,
                                //       children: [
                                //         SizedBox(height: screenHeight * 0.012),
                                //         Center(
                                //           child: Container(height: screenHeight * 0.0037, width: screenWidth * 0.102, color: AppColors.blackBlue),
                                //         ),
                                //         SizedBox(height: screenHeight * 0.03),
                                //         Padding(
                                //           padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
                                //           child: Row(
                                //             children: [
                                //               Expanded(
                                //                 child: InkWell(
                                //                   onTap: () {},
                                //                   child: Container(
                                //                     height: screenHeight * 0.055,
                                //                     decoration: BoxDecoration(
                                //                       color: AppColors.primary,
                                //                       borderRadius: BorderRadius.circular(10),
                                //                     ),
                                //                     child: Center(
                                //                       child: Text("Camera",
                                //                           style: GoogleFonts.poppins(fontSize: screenWidth * 0.04, fontWeight: FontWeight.w600, color: AppColors.white)),
                                //                     ),
                                //                   ),
                                //                 ),
                                //               ),
                                //               SizedBox(width: screenWidth * 0.025),
                                //               Expanded(
                                //                 child: InkWell(
                                //                   onTap: () {},
                                //                   child: Container(
                                //                     height: screenHeight * 0.055,
                                //                     decoration: BoxDecoration(
                                //                       color: AppColors.primary,
                                //                       borderRadius: BorderRadius.circular(10),
                                //                     ),
                                //                     child: Center(
                                //                       child: Text("Gallery",
                                //                           style: GoogleFonts.poppins(fontSize: screenWidth * 0.04, fontWeight: FontWeight.w600, color: AppColors.white)),
                                //                     ),
                                //                   ),
                                //                 ),
                                //               ),
                                //             ],
                                //           ),
                                //         ),
                                //       ],
                                //     );
                                //   },
                                // );
                              },
                              child: Container(
                                height: 30,
                                width: 30,
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.camera_alt_outlined,
                                  color: AppColors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  BahamasTextFormField(
                    label: "Full Name",
                    hintText: "Enter Your Name",
                    controller: profileProvider.fullNameCController,
                    inputFormatters: [LengthLimitingTextInputFormatter(20)],
                  ),
                  Form(
                    key: _formKeyProfile,
                    child: BahamasTextFormField(
                      readOnly: false,
                      label: "Email Address",
                      hintText: "Enter Your Name",
                      controller: profileProvider.emailController,
                      validator: (val) {
                        if ((val ?? "").isEmpty) {
                          return "Please enter your email";
                        }
                        if (!RegExp(
                          r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                        ).hasMatch(val!)) {
                          return "Please enter a valid email";
                        }
                        return null;
                      },
                    ),
                  ),

                  BahamasDropDown(
                    label: BahamasTextWidget(
                      text: "Gender",
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackBlue,
                    ),
                    items: types,
                    borderColor: AppColors.black,
                    hintText: "Select Gender",
                    initialItem:
                        profileProvider.selectedGender.isEmpty
                            ? null
                            : profileProvider.selectedGender,
                    onChanged: (value) {
                      profileProvider.selectedGender == value;
                      profileProvider.setGenderValue(value!);
                      // feedbackProvider.setType(value!);
                      // setState(() {
                      //   _selectedType = value!;
                      // });
                    },
                  ),
                  // BahamasTextFormField(
                  //   label: "Gender",
                  //   hintText: "Male",
                  //   suffixIcon: Icon(Icons.male_rounded,color: Colors.black,),
                  // ),
                  BahamasTextFormField(
                    controller: profileProvider.dobController,
                    readOnly: true,
                    label: "Date of Birth",
                    hintText: "Pick Your Date of Birth",
                    isDense: false,
                    suffixIcon: InkWell(
                      onTap: () async {
                        DateFormat format = DateFormat("dd/MM/yyyy");
                        DateTime? date =
                            profileProvider.dobController.text.isEmpty
                                ? null
                                : format.parse(
                                  profileProvider.dobController.text,
                                );
                        final pickedDate = await showDatePicker(
                          context: context,
                          initialDate: date,
                          firstDate: DateTime(1900),
                          lastDate: DateTime.now(),
                        );
                        if (pickedDate != null) {
                          log(
                            "this is picked Date ${changeDateFormatUTCTODOB(pickedDate.toString())}",
                          );
                          final formatedDate = changeDateFormatUTCTODOB(
                            pickedDate.toString(),
                          );
                          profileProvider.dobController.text = formatedDate;
                        }
                      },
                      child: Icon(Icons.calendar_month_outlined),
                    ),
                  ),
                  // BahamasTextFormField(
                  //   label: "Interests   ",
                  //   controller: profileProvider.interestController,
                  // ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: BahamasTextWidget(
                      text: "Interests",
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackBlue,
                    ),
                  ),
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
                    child: CustomDropdown<String>.multiSelect(
                      hintText: "Select Interests",
                      initialItems: profileProvider.Interests,
                      onListChanged: (values) {
                        log("Selected roles: $values");
                        profileProvider.selectedMultiRole = values;
                        // log("Selected roles: ${policyProvider.categoryTags}");// Make sure you have this field
                      },
                      // controller: mpTeamProvider.roleMultiSelectController,
                      // listValidator: (selected) =>
                      // selected.isEmpty ? "Please select Interests" : null,
                      items: ["HealthCare", "Education", "Infrastructure"],
                      // policyProvider.categoryList,
                      //   onChanged: (p0) {
                      //   log("this is selected value $p0");
                      //   mpTeamProvider.roleController.text = p0!;
                      //   mpTeamProvider.selectedRole = p0;
                      //   // mpTeamProvider.setSelectedRole(p0!);
                      // },
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.036),
                  profileProvider.isButtonLoading
                      ? Center(
                        child: SizedBox(
                          height: 28.sp,
                          width: 28.sp,
                          child: CircularProgressIndicator(strokeWidth: 3),
                        ),
                      )
                      : BahamasButton(
                        textStyle: GoogleFonts.montserrat(
                          color: AppColors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: screenWidth * 0.050,
                        ),
                        radius: BorderRadius.circular(screenWidth * 0.25),
                        onTap: () {
                          if (_formKeyProfile.currentState?.validate() ??
                              false) {
                            profileProvider.updateProfile(context);
                          }
                        },
                        buttonText: 'Save Change',
                        width: null,
                        height: null,
                      ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
