import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../small-widgets/app_assets.dart';

class ContainerGey extends StatelessWidget {
  const ContainerGey({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                AppAssets.men4,
                height: 30,
                width: 30,
                fit: BoxFit.cover,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Text(
                                'Guy Hawkins',
                                style: TextStyle(
                                  fontFamily: GoogleFonts.cairo().fontFamily,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Image.asset(
                                AppAssets.doneIcons2,
                                height: 18,
                                width: 18,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            width: 430,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(9.0),
              border: Border.all(color: Color(0XFFE07819)),
              color: Color(0XFFFCF1E8),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: const Text(
                "Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae "
                    "eros posuere. In nulla quis rhoncus et ullamcorper praesent. Quam lorem nisi "
                    "lobortis sed diam. Mi adipiscing amet enim metus eget senectus lacus.",
                style: TextStyle(fontSize: 14, color: Colors.black87),
              ),
            ),
          ),
        ],
      ),
    );
  }
}