// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Screen/HomeScreen.dart';

class BMIclaclator extends StatelessWidget {
  const BMIclaclator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Homescreen());
  }
}
