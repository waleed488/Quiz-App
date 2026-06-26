import 'package:flutter/material.dart';
import 'package:flutter_application_1/answers_button.dart';
import 'package:flutter_application_1/data/questions.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key, required this.onSelectAnswer});

  final void Function(String selectedAnswer) onSelectAnswer;

  @override
  State<QuestionsScreen> createState() => _QuestionsScreenState();
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  int index = 0;

  void nextQuestion(String selectedAnswer) {
    widget.onSelectAnswer(selectedAnswer);

    if (index < questions.length - 1) {
      setState(() {
        index++;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[index];

    return Center(
      child: Container(
        margin: const EdgeInsets.all(40),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              currentQuestion.questionText,
              // style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              style: GoogleFonts.lato(
                textStyle: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 20),

            ...currentQuestion.getshuffledAnswers().map(
              (answer) => AnswersButton(
                text: answer,
                onTap: () {
                  nextQuestion(
                    answer,
                  ); // Call nextQuestion with the selected answer
                  // Handle answer selection
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
