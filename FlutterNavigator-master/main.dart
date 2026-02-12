import 'package:flutter/material.dart';
import 'package:navigatorroute/homepage.dart';
import 'package:navigatorroute/page1.dart';
import 'package:navigatorroute/page2.dart';
import 'package:navigatorroute/page3.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const Homepage(),
        '/p1': (context) => const Page1(),
        '/p2': (context) => const Page2(),
        '/p3': (context) => const Page3(),
      },
    );
  }
}
