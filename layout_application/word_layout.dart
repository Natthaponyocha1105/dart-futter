import 'package:flutter/material.dart';

class WordLayout extends StatelessWidget {
  const WordLayout({super.key});

  @override
  Widget build(BuildContext context) {

    final titleText = Container(
      padding: const EdgeInsets.all(20),
      child: const Text(
        'แนะนำตัวเอง',
        style: TextStyle(
          fontWeight: FontWeight.w800,
          letterSpacing: 0.5,
          fontSize: 24,
        ),
      ),
    );


    final subTitle = Container(
      padding: const EdgeInsets.all(20),
      child: const Text(
        'สวัสดีครับ ผมชื่อ ณัฐพล โยชะนะ ครับ\n'
        'ผมมีความสนใจในการเขียนโค้ด Dart ที่ สะอาด (Clean Code) และสามารถ ขยายระบบได้ง่าย\n'
        'ใช้ในการพัฒนาแอปพลิเคชัน Flutter ให้เป็นระบบระเบียบครับ',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: 'Georgia',
          fontSize: 18,
        ),
      ),
    );


    final ratings = Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.star, color: Colors.black, size: 20),
              Icon(Icons.star, color: Colors.black, size: 20),
              Icon(Icons.star, color: Colors.black, size: 20),
              Icon(Icons.star, color: Colors.black, size: 20),
              Icon(Icons.star, color: Colors.black, size: 20),
            ],
          ),
          const Text(
            '170 Reviews',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w800,
              fontFamily: 'Roboto',
              letterSpacing: 0.5,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );


    const descTextStyle = TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.w800,
      fontFamily: 'Roboto',
      letterSpacing: 0.5,
      fontSize: 16,
      height: 2,
    );

    final iconList = DefaultTextStyle.merge(
      style: descTextStyle,
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              children: [
                Icon(Icons.badge, color: const Color.fromARGB(255, 51, 28, 151)),
                const Text('นักศึกษา'),
                const Text('ปีที่ 3'),
              ],
            ),
            Column(
              children: [
                Icon(Icons.email, color: const Color.fromARGB(255, 0, 0, 0)),
                const Text('Email'),
                const Text('3661051541105@rmutr.ac.th'),
              ],
            ),
            Column(
              children: [
                Icon(Icons.phone, color: const Color.fromARGB(255, 21, 190, 18)),
                const Text('Phone:'),
                const Text('080-836-0273'),
              ],
            ),
          ],
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Self Introduction'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              'assets/folk1.jpg',
              width: double.infinity, 
              fit: BoxFit.cover,
            ),
            titleText,
            subTitle,
            ratings,
            iconList,
          ],
        ),
      ),
    );
  }
}