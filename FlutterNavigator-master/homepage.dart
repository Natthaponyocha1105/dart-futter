import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Homepage')),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () async {
              var value = await Navigator.pushNamed(context, '/p1');
              String data = value.toString();
              // ignore: use_build_context_synchronously
              myAlert(context, data);

              //   Navigator.pushNamed(
              //     context,
              //     '/p1',
              //     //ignore: use_build_context_synchronously
              //   ).then((value) => myAlert(context, value.toString()));
            },
            child: Text('Page 1'),
          ),
        ],
      ),
    );
  }

  void myAlert(BuildContext context, String txt) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Text('ค่าที่ส่งกลับคือ : {$txt}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('ตกลง'),
          ),
        ],
      ),
    );
  }
}
