import 'package:flutter_application_1/data/questions.dart';
import 'package:flutter_application_1/main.dart';
import 'package:flutter_application_1/models/questions.dart';
import 'package:flutter_application_1/models/answers.dart';
import 'package:flutter_application_1/models/personality.dart';
import 'package:flutter_application_1/screens/question_screen.dart';

final List<Questions> questions = [
  Questions(
    text: "How do you approach a difficult decision?",
    answers: [
      Answers(
        text: "Analyze all options logically",
        personality: Personality.Thinker,
      ),
      Answers(
        text: "Go with what feels right emotionally",
        personality: Personality.Feeler,
      ),
      Answers(
        text: "Make a checklist and plan it out",
        personality: Personality.Planner,
      ),
      Answers(
        text: "Take a leap and deal with results later",
        personality: Personality.Adventurer,
      ),
    ],
  ),
  Questions(
    text: "What excites you the most?",
    answers: [
      Answers(
        text: "Solving complex problems",
        personality: Personality.Thinker,
      ),
      Answers(
        text: "Connecting deeply with others ",
        personality: Personality.Feeler,
      ),
      Answers(
        text: "Creating a clear path to your goals",
        personality: Personality.Planner,
      ),
      Answers(
        text: "Exploring something new",
        personality: Personality.Adventurer,
      ),
    ],
  ),

  Questions(
    text: "Which best describes your work style?",
    answers: [
      Answers(
        text: " Detail-focused and logical",
        personality: Personality.Thinker,
      ),
      Answers(
        text: "People centered and intuitive",
        personality: Personality.Feeler,
      ),
      Answers(
        text: "Organized and systematic",
        personality: Personality.Planner,
      ),
      Answers(
        text: " Flexible and spontaneous",
        personality: Personality.Adventurer,
      ),
    ],
  ),

  Questions(
    text: "how do you recharge after a long day?",
    answers: [
      Answers(
        text: " Quiet reflection or reading",
        personality: Personality.Feeler,
      ),
      Answers(
        text: "Spending time with close friends",
        personality: Personality.Feeler,
      ),
      Answers(
        text: "Planning tomorrow's tasks",
        personality: Personality.Planner,
      ),
      Answers(
        text: "Doing something active or exciting",
        personality: Personality.Adventurer,
      ),
    ],
  ),

  Questions(
    text: "You are most comfortable when..",
    answers: [
      Answers(
        text: "things make logical sense",
        personality: Personality.Thinker,
      ),
      Answers(
        text: "Everyone is getting along",
        personality: Personality.Feeler,
      ),
      Answers(
        text: "there is a clear structure",
        personality: Personality.Planner,
      ),
      Answers(
        text: "you are free to try new things",
        personality: Personality.Adventurer,
      ),
    ],
  ),

  Questions(
    text: " Your biggest strength is...",
    answers: [
      Answers(text: "thinking critically", personality: Personality.Thinker),
      Answers(text: "empathizing with others", personality: Personality.Feeler),
      Answers(text: "Staying organized", personality: Personality.Planner),
      Answers(text: "Being adventurous", personality: Personality.Adventurer),
    ],
  ),
];
