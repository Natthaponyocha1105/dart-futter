import 'package:flutter/material.dart';
import 'dart:math';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _txtNumber = TextEditingController();

  var rand = Random();
  int answer = 0;
  var meassage = 'เดาตัวเลข 1 - 9';

  @override
  void initState() {
    super.initState();
    resetGame();
  }

  void resetGame(){
    answer = rand.nextInt(8)+1; //0-9
    _txtNumber.clear();
    setState(() {});
  }

  void checkAnswer(){
    int guessNumber = int.parse(
      _txtNumber.text
    ); //แปลงเลขจากก่องข้อความเป็น int
    if(_txtNumber.text.isEmpty)return; //กรณี ผู้ใช้ไม่ป้อนค่า
    if (answer == guessNumber){
      meassage = 'เก่งมาก!!';
    }else{
      meassage = 'ตอบผิด คำตอบที่ถูกคือ $answer';
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('G U E S S (1 - 9)'),
          backgroundColor: const Color.fromARGB(255, 203, 113, 219),
          ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
            TextField(
              controller: _txtNumber,
              keyboardType: TextInputType.numberWithOptions(),
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'ตัวเลข',
              ),
            ),
            SizedBox(height: 16,),
            Text(
              meassage, 
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  textStyle: TextStyle(fontSize: 16, ),
                ),
                onPressed: checkAnswer, 
                child: Text('ส่งคำตอบ')),
                SizedBox(width: 16,),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  textStyle: TextStyle(fontSize: 16, ),
                ),
                  onPressed: resetGame, 
                  child: Text('เริ่มต้นใหม่')
                  ),
                ],
              ),
            ],
          ),
        ),
      );
  }
}

