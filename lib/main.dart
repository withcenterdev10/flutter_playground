import 'package:flutter/material.dart';
import 'package:flutter_playground/auth/screens/sign_in_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: Scaffold(body: Center(child: const SignInScreen())),
    );
  }
}
