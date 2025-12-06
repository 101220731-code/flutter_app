import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/questions.dart';
import 'package:flutter_application_1/models/personality.dart';
import 'package:flutter_application_1/screens/question_screen.dart';
import 'package:flutter_application_1/screens/result_screen.dart';
import 'package:flutter_application_1/screens/start_screen.dart';

class PersonalityTest extends StatefulWidget {
  const PersonalityTest({super.key});

  @override
  State<PersonalityTest> createState() => _PersonalityTestState();
}

class _PersonalityTestState extends State<PersonalityTest> {
  int currentQuestionIndex = 0;

  Map<Personality, int> scores = {
    Personality.Adventurer: 0,
    Personality.Feeler: 0,
    Personality.Planner: 0,
    Personality.Thinker: 0,
  };

  void startTest() {
    setState(() {
      currentQuestionIndex = 1;
      scores.updateAll((key, value) => 0);
    });
  }

  void answerQuestion(Personality p) {
    setState(() {
      scores[p] = (scores[p] ?? 0) + 1;
      currentQuestionIndex++;
    });
  }

  Personality getFinalPersonality() {
    return scores.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
  }

  @override
  Widget build(BuildContext context) {
    if (currentQuestionIndex == 0) {
      return StartScreen(startTest);
    } else if (currentQuestionIndex <= questions.length) {
      return QuestionScreen(
        questions: questions[currentQuestionIndex - 1],
        onAnswer: answerQuestion,
      );
    } else {
      return ResultScreen(
        personality: getFinalPersonality(),
        restartTest: startTest,
      );
    }
  }
}
