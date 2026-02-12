import 'package:flutter/material.dart';
import 'package:gues_number/home_page.dart';


void main() => runApp(const MainApp());


class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quese Number Gues',home: HomePage(),
    );
  }
}
