import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/questions.dart';
import 'package:flutter_application_1/questions_summary.dart';

class ResultScreen extends StatelessWidget {
  ResultScreen({
    super.key,
    required this.onRestart,
    required this.chosenAnswers,
  });

  List<String> chosenAnswers = [];

  final VoidCallback onRestart;

  List<Map<String, Object>> get chosenAnswersMap {
    final List<Map<String, Object>> summary =
        []; //here even with final we can change the content
    // of the list but we cannot reassign it to a new list

    for (int i = 0; i < chosenAnswers.length; i++) {
      summary.add({
        'question_index': i,
        'questions': questions[i].questionText,
        'selected_answer': chosenAnswers[i],
        'correct_answer': questions[i].answers[0],
      });
    }
    return summary;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'You have completed the quiz!',
            style: TextStyle(fontSize: 24, color: Colors.white),
          ),
          const SizedBox(height: 20),

          SizedBox(
            height: 300,
            child: SingleChildScrollView(
              child: QuestionsSummary(summaryData: chosenAnswersMap),
            ),
          ),

          // QuestionsSummary(summaryData: chosenAnswersMap),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: onRestart,
            child: const Text('Restart Quiz'),
          ),
        ],
      ),
    );
  }
}
