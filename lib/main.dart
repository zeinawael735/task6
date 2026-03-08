import 'package:flutter/material.dart';
import 'package:task6/Home.dart';
import 'package:task6/LOGIN.dart';
import 'package:task6/SignUp.dart';
import 'package:task6/welcomeScreen.dart';

void main (){
  runApp(MyApp());

}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: welcomeScreen(),
    );
  }
}
