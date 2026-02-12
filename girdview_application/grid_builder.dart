import 'package:flutter/material.dart';

class GridBuilder extends StatelessWidget {
  const GridBuilder({super.key, required Center body});
  
  get index => null;

  void alert(BuildContext context, String msg) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(msg),
        actions: [
          TextButton(
            onPressed: ()=>Navigator.of(context).pop(), 
            child: Text('OK'))
        ],
      )
    );
  }

  GridTile buildFridTile(BuildContext context, int index){
    return GridTile(
      footer: GridTileBar(
        backgroundColor: Colors.black54,
        title: Text('สินค้า'),
        subtitle:Text('\$50'),
        trailing: InkWell(
          child:const Icon(Icons. zoom_in, size:30, color: Colors.white,),
          onTap: ()=>alert(context, 'เปิดดูสินค้า รหัส$index'),
        ),
    ),
    child: Image.network(
      'https://picsum.photos/250?ranom=$index', 
      fit: BoxFit.cover,
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(title: Text("GridView.build"), centerTitle: true,),
      body:GridView.builder(
        itemCount: 10,
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 200,
          childAspectRatio: 3/4,
          crossAxisSpacing: 5,
          mainAxisSpacing: 5,
        ),
        itemBuilder: (context, index)=> ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: buildFridTile(context,index+1),
        ),
      ),
    );
  }
}