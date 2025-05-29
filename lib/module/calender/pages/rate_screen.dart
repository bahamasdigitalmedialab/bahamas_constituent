import 'package:flutter/material.dart';

import '../../../components/Common_appbar.dart';
import '../../../small-widgets/app_colors.dart';

class RateScreenPage extends StatefulWidget {
  const RateScreenPage({super.key});

  @override
  _RateScreenPageState createState() => _RateScreenPageState();
}

class _RateScreenPageState extends State<RateScreenPage> {
  static const List<Map<String, Object>> _questions = [
    {
      'question': '1. How would you rate the event overall?',
      'options': ['Excellent', 'Good', 'Average', 'Poor'],
      'type': 'checkbox',
    },
    {
      'question': '2. What aspects of the event did you find most valuable?',
      'options': [
        'Speaker Presentations',
        'Networking Opportunities',
        'Venue & Arrangements',
        'Other (Text Box)',
      ],
      'type': 'checkbox',
    },
    {
      'question': '3. What improvements would you suggest for future events?',
      'type': 'text',
    },
    {
      'question': '4. How would you rate the event overall?',
      'options': ['Yes', 'No'],
      'type': 'checkbox',
    },
  ];
  final Map<String, dynamic> _selectedAnswers = {};
  final TextEditingController _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _handleAnswerChange(String question, dynamic value) {
    setState(() {
      _selectedAnswers[question] = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonAppbar(title: 'Review'),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              _buildEventInfoSection(),
              const SizedBox(height: 10),
              _buildQuestionsSection(),
              const SizedBox(height: 30),
              _buildSubmitButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEventInfoSection() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Event Name',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              Container(
                height: 30,
                decoration: BoxDecoration(
                  color: const Color(0XFF2C8B00),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    'General Event',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Date & Time',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              const Text(
                '05 March 2025',
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            "Brief Description",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 10),
          const Text(
            'Lorem ipsum dolor sit amet consectetur. '
            'Nec pharetra sit vitae eros posuere'
            '. In nulla quis rhoncus Lorem ipsum'
            ' dolor sit amet consectetur. Nec'
            ' pharetra sit vitae eros posuere'
            '. In nulla quis rhoncus',
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children:
          _questions.map((questionData) {
            final question = questionData['question'] as String;
            final type = questionData['type'] as String;
            final options = questionData['options'] as List<String>?;
            return Card(
              child: Container(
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
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        question,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    if (type == 'checkbox' && options != null)
                      _buildCheckboxOptions(
                        question,
                        options,
                        checkboxColor: Colors.orange,
                      )
                    else if (type == 'text')
                      _buildTextInput(question),
                  ],
                ),
              ),
            );
          }).toList(),
    );
  }

  Widget _buildCheckboxOptions(
    String question,
    List<String> options, {
    Color? checkboxColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children:
          options.map((option) {
            final isSelected =
                (_selectedAnswers[question] as List<String>?)?.contains(
                  option,
                ) ??
                false;
            return CheckboxListTile(
              title: Text(option, style: const TextStyle(fontSize: 14)),
              value: isSelected,
              onChanged: (bool? isChecked) {
                if (isChecked == true) {
                  List<String> currentSelection =
                      (_selectedAnswers[question] ?? <String>[])
                          .cast<String>()
                          .toList();
                  currentSelection.add(option);
                  _handleAnswerChange(question, currentSelection);
                } else {
                  List<String> currentSelection =
                      (_selectedAnswers[question] ?? <String>[])
                          .cast<String>()
                          .toList();
                  currentSelection.remove(option);
                  _handleAnswerChange(question, currentSelection);
                }
              },
              dense: true,
              controlAffinity:
                  ListTileControlAffinity
                      .leading,
              activeColor: checkboxColor,
              checkColor: Colors.white,
              side: BorderSide(color: checkboxColor ?? Colors.grey),
            );
          }).toList(),
    );
  }

  Widget _buildTextInput(String question) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextField(
          controller: _textController,
          decoration: const InputDecoration(
            hintText: 'Type your response...',
            border: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.deepOrangeAccent),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.deepOrangeAccent),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.deepOrangeAccent),
            ),
          ),
          maxLines: 5,
          minLines: 3,
          onChanged: (String value) => _handleAnswerChange(question, value),
        ),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0XFF00778B),
        padding: const EdgeInsets.symmetric(vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25.0)),
      ),
      child: const Text(
        'Submit Feedback',
        style: TextStyle(color: Colors.white, fontSize: 18),
      ),
    );
  }
}
