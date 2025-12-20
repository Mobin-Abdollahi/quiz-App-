import 'package:flutter/material.dart';
import 'package:quiz_application/gen/assets.gen.dart';
import 'package:quiz_application/question.dart';
import 'package:quiz_application/quiz_page.dart';
import 'package:quiz_application/loading_helper.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(
              image: AssetImage(Assets.images.quiz.path),
              height: 100,
            ),

            SizedBox(height: 40),

            ElevatedButton(
              onPressed: () async {
                await showLoading(context, 2);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => QuizPage(questions: jsQuestions),
                  ),
                );
              },

              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
              ),

              child: Text("start quiz"),
            ),
          ],
        ),
      ),
    );
  }
}
