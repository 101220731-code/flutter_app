import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  final void Function() startTest;
  const StartScreen(this.startTest, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Discover your personality type",
              style: TextStyle(
                color: Colors.white,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text("❤️", style: TextStyle(fontSize: 25)),
                SizedBox(width: 10),
                Text("🗺️", style: TextStyle(fontSize: 25)),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text("📅", style: TextStyle(fontSize: 25)),
                SizedBox(width: 10),
                Text("🧠", style: TextStyle(fontSize: 25)),
              ],
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: startTest,
              style: ElevatedButton.styleFrom(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 40,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(12),
                ),
                backgroundColor: Colors.white,
              ),
              child: Text(
                "start test",
                style: TextStyle(fontSize: 18, color: Colors.pink),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
