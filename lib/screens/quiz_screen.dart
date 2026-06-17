import 'package:flutter/material.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: ElevatedButton(onPressed: () {},
      style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFF5F5F5)),
       child: Text("30 seconds")),),
    );
  }
}