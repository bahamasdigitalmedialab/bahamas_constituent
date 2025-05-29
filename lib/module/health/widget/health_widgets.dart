import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../small-widgets/app_assets.dart';

class Health_widget extends StatelessWidget {
  const Health_widget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9.0),
      ),
      height: 179,
      padding: const EdgeInsets.all(10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            AppAssets.men4,
            height: 40,
            width: 40,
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
                    Row(
                      children: const [
                        Text(
                          "7h",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(Icons.more_horiz, size: 20),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  "Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae "
                      "eros posuere. In nulla quis rhoncus et ullamcorper praesent. Quam lorem nisi "
                      "lobortis sed diam. Mi adipiscing amet enim metus eget senectus lacus.",
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}