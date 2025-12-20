import 'package:flutter/material.dart';
import 'package:quiz_application/loading_helper.dart';
import 'package:quiz_application/result_page.dart';
import 'package:quiz_application/question.dart';

class QuizPage extends StatefulWidget {
  final List<Question> questions;

  const QuizPage({super.key, required this.questions});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentIndex = 0;
  int selectedOption = -1;
  int score = 0;

  @override
  Widget build(BuildContext context) {
    final question = widget.questions[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Question ${currentIndex + 1} of ${widget.questions.length}",
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 96, 11, 104),
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              question.question,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            ...List.generate(
              question.options.length,
              (i) => Container(
                margin: EdgeInsets.only(bottom: 12),
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      selectedOption = i;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    backgroundColor:
                        selectedOption == i ? Colors.deepPurple : Colors.black54,
                    foregroundColor: Colors.white,
                  ),
                  child: Text(question.options[i]),
                ),
              ),
            ),

            Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                (currentIndex > 0)
                    ? ElevatedButton(
                        onPressed: () async {
                          await showLoading(context, 1);

                          setState(() {
                            currentIndex--;
                            selectedOption = -1;
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[800],
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                              horizontal: 28, vertical: 14),
                        ),
                        child: Text("Back"),
                      )
                    : SizedBox(width:150 ,height: 100,),

                ElevatedButton(
                  onPressed: selectedOption == -1
                      ? null
                      : () async {
                          if (selectedOption == question.correctAnswerIndex) {
                            score++;
                          }

                          if (currentIndex ==
                              widget.questions.length - 1) {
                            await showLoading(context, 2);

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ResultPage(
                                  score: score,
                                  total: widget.questions.length,
                                ),
                              ),
                            );
                            return;
                          }

                          await showLoading(context, 1);

                          setState(() {
                            currentIndex++;
                            selectedOption = -1;
                          });
                        },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: Colors.grey,
                  ),
                  child: Text(
                    currentIndex == widget.questions.length - 1
                        ? "Finish"
                        : "Next",
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
