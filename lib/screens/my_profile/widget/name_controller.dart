import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NameContainer extends StatelessWidget {
  final String fullName;
  final String email;
  final String gender;
  final String dateofBirth;
  final List<String> interests;
  const NameContainer({
    super.key,
    required this.fullName,
    required this.email,
    required this.gender,
    required this.dateofBirth,
    required this.interests,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 190,
      decoration: BoxDecoration(
        color: const Color(0XFFE5F1F3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Full Name',
                    style: TextStyle(
                      color: Colors.black54,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      fontFamily: GoogleFonts.montserrat().fontFamily,
                    ),
                  ),
                  Text(
                    fullName,
                    maxLines: null,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontFamily: GoogleFonts.montserrat().fontFamily,
                      overflow: TextOverflow.clip,

                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Email',
                    style: TextStyle(
                      color: Colors.black54,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      fontFamily: GoogleFonts.montserrat().fontFamily,
                    ),
                  ),
                  Text(
                    email,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontFamily: GoogleFonts.montserrat().fontFamily,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Gender',
                    style: TextStyle(
                      color: Colors.black54,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      fontFamily: GoogleFonts.montserrat().fontFamily,
                    ),
                  ),
                  Text(
                    gender,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontFamily: GoogleFonts.montserrat().fontFamily,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Date of Birth',
                    style: TextStyle(
                      color: Colors.black54,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      fontFamily: GoogleFonts.montserrat().fontFamily,
                    ),
                  ),
                  Text(
                    dateofBirth,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontFamily: GoogleFonts.montserrat().fontFamily,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Interests',
                    style: TextStyle(
                      color: Colors.black54,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      fontFamily: GoogleFonts.montserrat().fontFamily,
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,

                    children:
                        interests
                            .map(
                              (e) => Padding(
                                padding: const EdgeInsets.only(right: 0.0),
                                child: Text(
                                  e,
                                  // interests.toList().toString(),
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                    fontFamily:
                                        GoogleFonts.montserrat().fontFamily,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                  ),
                  // Text(
                  //   interests.toList().toString(),
                  //   style: TextStyle(
                  //       fontSize: 15,
                  //       fontWeight: FontWeight.bold,
                  //       color: Colors.black,
                  //       fontFamily: GoogleFonts.montserrat().fontFamily
                  //   ),
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
