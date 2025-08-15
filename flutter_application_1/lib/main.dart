import 'package:flutter/material.dart';
import 'package:flutter_application_1/main_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Quicksand', // 👈 applies to all text in the app
      ),
      home: MainPage(),
    );
  }
}
