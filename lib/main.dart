import 'package:flutter/material.dart';
import 'package:learningproject/screens/auth_screen.dart';
import 'package:learningproject/screens/collegeheader.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gate Pass App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home:AuthScreen()
    );
  }
}
