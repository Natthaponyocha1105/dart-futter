import 'dart:math';

import 'package:flutter/material.dart';

class Page1 extends StatelessWidget {
  const Page1({super.key});

  @override
  Widget build(BuildContext context) {
    var args = ModalRoute.of(context)!.settings.arguments;
    var rnd = Random();
    args = rnd.nextInt(10000);
    return Scaffold(
      appBar: AppBar(title: const Text('Page 1')),
      body: Column(
        children: [
          Text('Employee Id: $args'),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context, args.toString());
                },
                child: Text('Go Back'),
              ),
              SizedBox(width: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/p2',
                    arguments: {'id': args, 'name': 'Thump', 'gender': false},
                  );
                },
                child: Text('Page 2'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
