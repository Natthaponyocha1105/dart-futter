import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    var scaffold = Scaffold(
      appBar: AppBar(title: const Text('G U E S S(1 - 9)')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'ตัวเลข',
              ),
            ),
            SizedBox(height: 16),
            Text(
                'เดาตัวเลข 1 - 9'
              ),
            SizedBox(height: 10), 
            Row(
              mainAxisAlignment: MainAxisAlignment.center, 
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue, 
                    foregroundColor: Colors.white, 
                  ),
                  onPressed: () {}, 
                  child: const Text('ส่งคำตอบ'),
                ),
                const SizedBox(width: 10), 
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:  Colors.red,
                    foregroundColor: Colors.white, 
                  ),
                  onPressed: () {}, 
                  child: const Text('รีเซ็ทเกม'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
    return scaffold;
  }
}