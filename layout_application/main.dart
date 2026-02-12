import 'package:flutter/material.dart';
//import 'package:layout_application/assignt_layout.dart';
//import 'package:layout_application/second_layout.dart';
//import 'package:layout_application/third_layout.dart';
//import 'package:layout_application/word_layout.dart';
import 'package:layout_application/word_layout2.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: const WordLayout2()
    );
  }
}
