
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../components/Common_appbar.dart';
import '../../../components/bahamas_button.dart';
import '../../../components/bahamas_text_field.dart';
import '../../../components/sizes_box.dart';
import '../../../small-widgets/app_assets.dart';

class AddMemberScreen extends StatefulWidget {
  const AddMemberScreen({super.key});

  @override
  State<AddMemberScreen> createState() => _AddMemberScreenState();
}

class _AddMemberScreenState extends State<AddMemberScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Add New Team Member"),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: [
                // Full name
                BahamasTextFormField(
                  label: "Full Name",
                  hintText: "Enter full name",
                  inputFormatters: [LengthLimitingTextInputFormatter(25)],
                  prefixIcon: Container(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    height: 40,
                    child: Image.asset(
                      AppAssets.userIcon,
                      height: 20,
                      fit: BoxFit.contain,
                      color: Colors.grey,
                    ),
                  ),
                  // controller: authProvider.nameController,
                ),
                // Email
                BahamasTextFormField(
                  label: "Email Address",
                  hintText: "Enter Email address",
                  inputFormatters: [LengthLimitingTextInputFormatter(25)],
                  prefixIcon: Container(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    height: 40,
                    child: Image.asset(
                      AppAssets.mailIcon,
                      height: 20,
                      fit: BoxFit.contain,
                      color: Colors.grey,
                    ),
                  ),
                  // controller: authProvider.emailController,
                ),
                // Role
                BahamasTextFormField(
                  label: "Assign Role",
                  hintText: "Enter Role",
                  inputFormatters: [LengthLimitingTextInputFormatter(25)],
                  suffixIcon: Icon(Icons.keyboard_arrow_down_rounded),
                ),
                SizedBox(
                  height: h * 0.6,
                ),
                BahamasButton(
                  height: 55,
                  radius: BorderRadius.circular(98),
                  width: MediaQuery.of(context).size.width,
                  onTap: () {},
                  textSize: 16,
                  buttonText: "Add Team Member",
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
