import 'package:flutter/material.dart';
import 'package:ui_screens/task.dart';
import 'package:ui_screens/task_1.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Task(),
    );
  }
}