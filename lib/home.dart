import 'package:flutter/material.dart';

class Home extends StatelessWidget{
  const Home(this.startQuiz, {super.key});

  final void Function() startQuiz;

  @override
  Widget build(context) {
    return Center(
     child: Column(
       mainAxisSize: MainAxisSize.min,
       children: [
         Image.asset(
           'assets/images/quiz-logo.png',
           width: 300,
           color: Color.fromARGB(20, 0, 0, 0),
         ),
         /*Opacity(
              opacity: 0.6,
              child: Image.asset('assets/images/quiz-logo.png', width: 300,)
         ),*/
         const SizedBox(height: 80,),
         const Text(
           'Learn Flutter the fun way !',
           style: TextStyle(
               color: Color.fromARGB(150, 250, 250, 250),
               fontSize: 24
           ),
         ),
         const SizedBox(height: 30,),
         OutlinedButton.icon(
             onPressed: startQuiz,
             style: OutlinedButton.styleFrom(foregroundColor: Colors.white),
             //child: Text('Start Quiz')
             icon: const Icon(Icons.arrow_right_alt),
             label: const Text('Start Quiz'),
         ),
       ],
     ) //Text('Welcome to my project'),
    );
    
    /*Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset('assets/images/quiz-logo.png'), 
          Text('Learn Flutter the fun way !'),
          TextButton(
              onPressed: () {},
              child: Text('Start Quiz')
          )
        ],
      );*/
  }
}