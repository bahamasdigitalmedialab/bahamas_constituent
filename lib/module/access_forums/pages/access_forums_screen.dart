
import 'package:flutter/material.dart';

import '../../../components/Common_appbar.dart';
import '../../../components/bahamas_text_field.dart';
import '../../../components/sizes_box.dart';
import '../../health/pages/health.dart';
import '../widgets/access_forums_widget.dart';

class AccessForumsScreen extends StatefulWidget {
  const AccessForumsScreen({super.key});

  @override
  State<AccessForumsScreen> createState() => _AccessForumsScreenState();
}

class _AccessForumsScreenState extends State<AccessForumsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Access Forums"),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            child: Column(
              children: [
                BahamasTextFormField(
                  hintText: "Search",
                  prefixIcon: Icon(Icons.search),
                ),
                hSizedBox1,
                GestureDetector(
                  onTap: (){
                    Navigator.push(context,MaterialPageRoute(builder: (context)=>Health()));
                  },
                  child: AccessForumsWidget(
                    title: "Health",
                    onTap: (){
                    },
                  ),
                ),
                AccessForumsWidget(
                  title: "Education",
                  onTap: (){},
                ),
                AccessForumsWidget(
                  title: "Roads",
                  onTap: (){},
                ),
                AccessForumsWidget(
                  title: "Infrastructure",
                  onTap: (){},
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
