import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/personality.dart';
import 'package:flutter_application_1/models/questions.dart';

class QuestionScreen extends StatelessWidget {
  final Questions questions;
  final void Function(Personality) onAnswer;
  const QuestionScreen({
    required this.questions,
    required this.onAnswer,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink,
      body: Padding(
        padding: EdgeInsetsGeometry.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "How Do you approuch a difficult decision",
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 30),
            Text(
              questions.text,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 24),
            ...questions.answers.asMap().entries.map((entry) {
              final answers = entry.value;

              return Padding(
                padding: EdgeInsetsGeometry.symmetric(vertical: 8),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => onAnswer(answers.personality),
                    style: ElevatedButton.styleFrom(
                      shape: StadiumBorder(),
                      padding: EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.pink,
                      elevation: 2,
                    ),

                    child: Text(
                      answers.text,
                      style: TextStyle(color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
