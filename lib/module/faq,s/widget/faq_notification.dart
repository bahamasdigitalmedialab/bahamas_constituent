import 'package:bahamas_constituent/components/Common_appbar.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FaqsNotification extends StatelessWidget {
  const FaqsNotification ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Faq's"),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Text(
              "MP's Duties",
              style: GoogleFonts.montserrat(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0XFF0D0221),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 10,
              itemBuilder: (context, index) {
                return FaqExpansionTile(
                  question: "Lorem ipsum dolor sit amet consectetur ?",
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class FaqExpansionTile extends StatelessWidget {
  final String question;
  const FaqExpansionTile({
    super.key,
    required this.question,
  });
  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: Text(
        question,
        style: GoogleFonts.montserrat(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Color(0XFF313E47),
        ),
      ),
      trailing: const Icon(Icons.keyboard_arrow_down),
    );
  }
}
