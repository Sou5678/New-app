import 'package:flutter/material.dart';
import 'home_page.dart';
import 'login_page.dart'; // <-- Make sure this import is there

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: LoginPage(), // <-- Change this line to LoginPage()
    );
  }
}
