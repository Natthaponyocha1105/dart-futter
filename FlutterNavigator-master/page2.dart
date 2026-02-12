import 'package:flutter/material.dart';

class Page2 extends StatelessWidget {
  const Page2({super.key});

  @override
  Widget build(BuildContext context) {
    var args = ModalRoute.of(context)!.settings.arguments;
    var argsMap = args as Map<String, dynamic>;
    var id = argsMap['id'];
    var name = argsMap['name'];
    var gender = argsMap['gender'];
    return Scaffold(
      appBar: AppBar(title: const Text('Page 2')),
      body: Column(
        children: [
          Text('Employee Id: $id'),
          Text('Name: $name'),
          Text('Gender: $gender'),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Go Back'),
              ),
              SizedBox(width: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/p3');
                },
                child: Text('Page 3'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
