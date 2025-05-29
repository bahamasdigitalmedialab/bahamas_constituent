
import 'package:bahamas_constituent/module/health/pages/reply_screen.dart';
import 'package:bahamas_constituent/small-widgets/app_assets.dart';
import 'package:flutter/material.dart';

import '../../../components/Common_appbar.dart';
import '../widget/health_widgets.dart';

class Health extends StatelessWidget {
  const Health({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Health"),
      body: Padding(
        padding: const EdgeInsets.only(top: 29.0, right: 12.0, left: 12.0),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>ReplyScreen()));
                },
                child: Card(
                  elevation: 1,
                  child: Health_widget(),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Image.asset(AppAssets.massageChats),
                  SizedBox(
                    width: 8,
                  ),
                  const Text(
                    "26 replies.",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Card(
                elevation: 1,
                child: Health_widget(),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Image.asset(AppAssets.massageChats),
                  SizedBox(
                    width: 8,
                  ),
                  const Text(
                    "26 replies.",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Card(
                elevation: 1,
                child: Health_widget(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
