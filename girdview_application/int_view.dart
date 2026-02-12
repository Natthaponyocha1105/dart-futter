import 'package:flutter/material.dart';
import 'dart:math';

class ListsView extends StatelessWidget {
  const ListsView({super.key, required Center body}); 

  List<Widget> listItem() {
    var items = ["Iphone", "Ipad", "AMD", "Nvidia", "Sumsung", "Amazor", "IOS"];
    List<Widget> mylist = List.generate(
      items.length,
      (index) => Container(
        padding: EdgeInsets.all(10),
        margin: EdgeInsets.all(5),
        decoration: BoxDecoration(
            color: const Color.fromARGB(255, 156, 156, 156),
            borderRadius: BorderRadius.circular(10)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [Text(items[index]), Icon(Icons.arrow_forward_ios)],
        ),
      ),
    );
    return mylist;
  }

  List<Widget> buildListTile(BuildContext context) {
    var list = <Widget>[];
    var leadingicon = [
      Icons.star,
      Icons.favorite,
      Icons.wifi,
      Icons.phone,
      Icons.settings
    ];
    var items = ['Star', 'Heart', 'Wi-Fi', 'Phone', 'Gear'];
    
    for (int i = 0; i < items.length; i++) {
      int price = 10 + Random().nextInt(50); 
      
      list.add(ListTile(
        shape: RoundedRectangleBorder(
          side: BorderSide(width: 1, color: Colors.blueGrey),
          borderRadius: BorderRadius.circular(10),
        ),
        leading: Icon(leadingicon[i], size: 36),
        title: Text(items[i]),
        subtitle: Text('ราคา: $price'), 
        trailing: InkWell(
          child: const Icon(
            Icons.forward_rounded,
            size: 30,
            color: Colors.white,
          ),
          onTap: () => alert(context, 'สินค้า: ${items[i]}ราคา: $price บาท'),
        ),
        tileColor: const Color.fromRGBO(166, 132, 221, 1),
        iconColor: Colors.deepPurpleAccent,
        contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      ));
      list.add(SizedBox(
        height: 10,
      ));
    }

    return list;
  }

  void alert(BuildContext context, String msg) {
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              content: Text(msg),
              actions: [
                TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text('OK'))
              ],
            ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ListView"),
        centerTitle: true,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(vertical: 25, horizontal: 20),

        children: buildListTile(context), 
      ),
    );
  }
}