import 'package:flutter/material.dart';
import '../../../components/Common_appbar.dart';
import '../../../components/bahamas_text_field.dart';
import '../../../small-widgets/app_assets.dart';
import '../widget/container_gey.dart';

class Editthread extends StatelessWidget {
  const Editthread({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: CommonAppbar(title: "Edit thread"),
      body: Padding(
        padding: const EdgeInsets.only(top: 29.0, right: 12.0, left: 12.0),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ContainerGey(),
              const SizedBox(height: 90),
              Padding(
                padding: const EdgeInsets.all(6.0),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      flex: 5,
                      child: BahamasTextFormField(hintText: "Type a massage"),
                    ),
                    SizedBox(width: screenWidth * 0.015),
                    Expanded(
                      flex: 1,
                      child:
                      InkWell(
                        onTap: () {
                        },
                        child: Container(
                          width: 40,
                          height: 50,
                          decoration: BoxDecoration(
                            color: const Color(0XFF00778B),
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          child: Center(
                            child: Image.asset(
                              AppAssets.send,
                              width: screenWidth * 0.05,
                              height: screenHeight * 0.023,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}