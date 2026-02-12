import 'package:flutter/material.dart';
import 'package:sqlite_crud_app/screens/student_screen.dart';
//import 'package:sqlite_exampleforstudent/screens/student_screen.dart';


void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StudentScreen()
    );
  }
}
