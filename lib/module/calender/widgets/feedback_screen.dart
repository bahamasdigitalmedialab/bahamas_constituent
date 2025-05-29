import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FeedbackScreen extends StatelessWidget {
  const FeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 18.0),
          child: Text(
            'Feedbacks',
            style: TextStyle(fontSize: 20, fontFamily: GoogleFonts.poppins().fontFamily),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: SingleChildScrollView(
            child: Card(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(9.0),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Text('1. How would you rate the event overall?',style: TextStyle(fontSize:16,fontWeight: FontWeight.w600 ),),
                      SizedBox(height:9),
                      _buildFeedbackQuestion(
                        question: '',
                        options: {
                          'Excellent': 50,
                          'Good': 30,
                          'Average': 15,
                          'Poor': 5,
                        },
                        displayOptionsRight:
                        true,
                      ),
                      _buildFeedbackQuestion(
                        question: '2. What aspects of the event did you find the most...',
                        options: {
                          'Speaker Presentations': 50,
                          'Networking Opportunities': 30,
                          'Venue & Arrangements': 15,
                          'Other (Text Box)': 5,
                        },
                      ),
                      _buildFeedbackQuestion(
                        question: '3. What aspects of event did you find the most',
                        options: {
                          'Speaker Presentations': 50,
                          'Networking Opportunities': 50,
                          'Venue & Arrangements': 15,
                          'Other (Text Box)': 5,
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFeedbackQuestion({
    required String question,
    required Map<String, int> options,
    bool displayOptionsRight = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 14.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!displayOptionsRight)
            Padding(
              padding: const EdgeInsets.only(top: 1.0),
              child: Text(
                question,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
            ),
          if (displayOptionsRight)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 7,
                  child: Column(
                    children: options.entries.map((entry) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: _buildFeedbackOption(entry.key, entry.value,
                            isHorizontal: true),
                      );
                    }).toList(),
                  ),
                ),
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: options.entries.map((entry) {
                return _buildFeedbackOption(entry.key, entry.value);
              }).toList(),
            ),
        ],
      ),
    );
  }

  Widget _buildFeedbackOption(String option, int percentage,
      {bool isHorizontal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: isHorizontal
          ? Row(
        children: [
          Text(option, style: const TextStyle(fontSize: 14)),
          const SizedBox(width: 10),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      top: -18,
                      left: constraints.maxWidth * (percentage / 100),
                      child: Text(
                        '$percentage%',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                    Container(
                      height: 10,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                      height: 8,
                      width: constraints.maxWidth * (percentage / 100),
                      decoration: BoxDecoration(
                        color: Colors.deepOrangeAccent,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      )
          : Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(option, style: const TextStyle(fontSize: 14)),
          const SizedBox(height: 27),
          LayoutBuilder(
            builder: (context, constraints) {
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    top: -18,
                    left: constraints.maxWidth * (percentage / 100),
                    child: Text(
                      '$percentage%',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  Container(
                    height: 10,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                    height: 8,
                    width: constraints.maxWidth * (percentage / 100),
                    decoration: BoxDecoration(
                      color: Colors.deepOrangeAccent,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

