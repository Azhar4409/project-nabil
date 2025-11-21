import 'package:flutter/material.dart';
import 'sign_in_page.dart';

void main() {
  runApp(const UrbanThreadsApp());
}

class UrbanThreadsApp extends StatelessWidget {
  const UrbanThreadsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Urban Threads',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
      ),
      debugShowCheckedModeBanner: false,
      home: SignInPage(),
    );
  }
}
