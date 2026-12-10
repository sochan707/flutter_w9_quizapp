import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';
import 'questions/question_screen.dart';
import 'result/result_screen.dart';

enum Pages {welcome, question, result}

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  Pages currentPage = Pages.welcome;
  int currentQuestionId = 0;
  List<String> playerAnswer = [];

  Widget showCurrentPage(){
    switch (currentPage){
      case Pages.welcome:
        return WelcomeScreen(title: widget.quizService.quiz.title, onStartPresssed: onStartPressed);
      case Pages.question:
        return QuestionScreen(onAnswerSelected: onAnswerSelected, question: widget.quizService.quiz.questions[currentQuestionId]);
      case Pages.result:
        return ResultScreen(onReStartPressed: onReStartPressed, seletedAnswers: playerAnswer, questions: widget.quizService.quiz.questions);
    }
  }

  void onStartPressed() {
    // todo: Navigate to the question screen
    setState(() {
      currentPage = Pages.question;
    });
  }

    void onAnswerSelected(String answer) {
    // todo: Navigate to the next question
    setState(() {
      playerAnswer.add(answer);

      if(currentQuestionId < widget.quizService.quiz.questions.length - 1){
        currentQuestionId++;
      } else {
        currentPage = Pages.result;
      }
    });
    
  }

    void onReStartPressed() {
    // todo: Navigate to the welcome screen
    setState(() {
      playerAnswer = [];
      currentQuestionId = 0;
      currentPage = Pages.welcome;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          // Temporary welcome screen !! To be updated
          child: showCurrentPage(),
        ),
      ),
    );
  }
}
