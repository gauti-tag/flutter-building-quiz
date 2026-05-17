import 'package:flutter/material.dart';
import 'package:quiz/home.dart';
import 'package:quiz/questions_screen.dart';
class Quiz extends StatefulWidget{
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz>{
  Widget? activeScreen;

  @override
  void initState() {
    activeScreen  = Home(switchScreen);
    super.initState();
  }

  void switchScreen(){
    setState(() {
      activeScreen = const QuestionsScreen();
    });
  }
  @override
  Widget build(context){
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
                colors: [
                  Color.fromARGB(225, 78, 13, 151),
                  Color.fromARGB(225, 107, 15, 168),
                ]),
          ),
          child: activeScreen,
        ),
      ),
    );
  }
}
