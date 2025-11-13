//Roulette Wheel

import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: const Color(0xFFD41415),
        appBar: AppBar(
          title: Text(
            'Roulette Wheel',
          ),
          backgroundColor: const Color(0xFFD41415),
        ),
        body: WheelApp(),
      ),
    ),
  );
}

class WheelApp extends StatefulWidget {
  const WheelApp({super.key});

  @override
  State<WheelApp> createState() => _WheelAppState();
}

class _WheelAppState extends State<WheelApp> {
  int WheelNo = 2;

  void WheelNumber() {
    List<int> Numbers = [2, 6, 13, 19, 21, 22, 31, 33, 35];
    WheelNo = Numbers[Random().nextInt(Numbers.length)];
    setState(() {
      WheelNo;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsetsDirectional.only(top: 20),
              child: Text(
                'Roulette Wheel',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFDDC12C),
                ),
              ),
            ),
            Expanded(
              child: TextButton(
                onPressed: () {
                  WheelNumber();
                  print('Wheel is rolled!!');
                },
                child: Image.asset(
                  'assets/images/roulette/$WheelNo.png',
                  height: 500,
                  width: 500,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
