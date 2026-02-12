import 'package:flutter/material.dart';

class GridCount extends StatelessWidget {
  const GridCount({super.key, required Center body});

  Container fruitBox(String text, Color colour){
    return Container(
        color: colour,
        alignment: Alignment.center,
        child: Text(
          text, style: TextStyle(
            fontSize: 20, 
            color :Colors.white, 
            fontWeight: FontWeight.bold
          ),
        ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("MyGridView"),centerTitle: true,),
      body: GridView.count(
        scrollDirection: Axis.vertical,
        crossAxisCount: 2,
        childAspectRatio: 3/2,
        padding: const EdgeInsets.all(16),
        crossAxisSpacing: 7,
        mainAxisSpacing: 7,
        children: [
          fruitBox("Apple", Colors.amber),
          fruitBox("Oragne", Colors.blue),
          fruitBox("Banana", Colors.red),
          fruitBox("Durian", Colors.green),
          fruitBox("grape", Colors.pink)
        ],
      ),
    );
  }
}