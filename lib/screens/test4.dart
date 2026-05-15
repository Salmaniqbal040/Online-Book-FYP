import 'package:flutter/material.dart';

class Testfor extends StatelessWidget {
  const Testfor({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xfffa0202),
      body: Column(
        children: [
          Text(
            "umair",
            style: TextStyle(color: Color(0xffffffff), fontSize: 24),
          ),
          Row()
        ],
      ),
    );
  }
}
