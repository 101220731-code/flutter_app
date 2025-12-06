import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/personality.dart';

class ResultScreen extends StatelessWidget {
  final Personality personality;
  final VoidCallback restartTest;

  const ResultScreen({
    required this.personality,
    required this.restartTest,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final messages = {
      Personality.Feeler:
          "You are a Feeler ❤️ Empathetic, warm, and guided by emotion.",
      Personality.Thinker:
          "You are a Thinker 🗺️ Logical, curious, and focused on ideas.",
      Personality.Planner:
          "You are a Planner 📅 Organized, strategic, and goal-oriented.",
      Personality.Adventurer:
          "You are an Adventurer 🧠 Spontaneous, bold, and always exploring.",
    };

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 138, 10, 189),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                personality.toString().split('.').last,
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 20),
              Text(
                messages[personality]!,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 40, color: Colors.white),
              ),
              SizedBox(height: 40),
              ElevatedButton(
                onPressed: restartTest,
                child: Text("Restart Quiz"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
