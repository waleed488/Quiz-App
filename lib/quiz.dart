import 'package:flutter/material.dart';
import 'package:flutter_application_1/QuestionsScreen.dart';
import 'package:flutter_application_1/Quiz_Container.dart';
import 'package:flutter_application_1/data/questions.dart';
import 'package:flutter_application_1/result_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});
  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  List<String> selectedAnswers = [];
  // Widget activeScreen =  QuizContainer(
  //   () {
  //     // Implementation for switchScreen
  //   },
  //   Color.fromARGB(255, 107, 6, 97)
  // );

  late Widget activeScreen;

  void chooseAnswer(String answer) {
    print('Selected: $answer'); // debug

    selectedAnswers.add(answer);

    print(selectedAnswers); //

    if (selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = ResultScreen(
          onRestart: restartQuiz,
          chosenAnswers: selectedAnswers,
        );
      });
      //        activeScreen = Center(
      //   child: Column(
      //     mainAxisSize: MainAxisSize.min,
      //     children: [
      //       Text(
      //         'You have completed the quiz!\nSelected Answers: ${selectedAnswers.join(', ')}',
      //         style: const TextStyle(
      //           fontSize: 24,
      //           color: Colors.white,
      //         ),
      //         textAlign: TextAlign.center,
      //       ),
      //       const SizedBox(height: 20),
      //       ElevatedButton(
      //         onPressed: () {
      //           setState(() {
      //             selectedAnswers = [];
      //             activeScreen = QuizContainer(switchScreen);
      //           });
      //         },
      //         child: const Text('Restart Quiz'),
      //       ),
      //     ],
      //   ),
      // );
    }
  }

  @override
  void initState() {
    super.initState();
    activeScreen = QuizContainer(switchScreen);
  }

  void switchScreen() {
    setState(() {
      activeScreen = QuestionsScreen(onSelectAnswer: chooseAnswer);
    });
  }

  void restartQuiz() {
    setState(() {
      selectedAnswers = [];
      activeScreen = QuizContainer(switchScreen);
    });
  }

  // if(activeScreen == 'results_screen') {
  //   Widget activeScreen = ResultScreen();

  //   // Reset the quiz when the result screen is shown
  //   selectedAnswers = [];

  // }

  @override
  Widget build(context) {
    //  Widget activeScreen = QuizContainer(switchScreen);

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.fromARGB(255, 107, 6, 97),
                Color.fromARGB(255, 189, 20, 20),
              ],
            ),
          ),

          child: activeScreen,
        ),
      ),
    );
  }
}
