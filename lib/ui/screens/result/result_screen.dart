import 'package:flutter/material.dart';
import 'package:w9_practice/model/question.dart';
import '../../widgets/app_button.dart';
 
class ResultScreen extends StatelessWidget {
  ResultScreen(
      {super.key,
      required this.onReStartPressed, required this.seletedAnswers, required this.questions});
 
  final VoidCallback onReStartPressed;
  List<String> seletedAnswers;
  List<Question> questions;

  int get score {
    int resultScore = 0;
    for(int i = 0; i < questions.length; i++){
      if(seletedAnswers[i] == questions[i].goodAnswer) resultScore++;
    }
    return resultScore;
  } // To be replaced with actual score logic
 
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("You got $score !",
          style : const TextStyle(fontSize: 25, color: Colors.white)),
        
          const SizedBox(height: 30),
          AppButton(
            "Restart Quiz",
            onTap: onReStartPressed,
            icon: Icons.restart_alt,
          )
        ],
      ),
    );
  }
} 