import 'package:facebook_design/screens/Tabs/home_screen.dart';
import 'package:facebook_design/screens/Tabs/splach_screen.dart';
import 'package:facebook_design/screens/main_screen.dart';
import 'package:facebook_design/screens/main_screen.dart';
import 'package:facebook_design/screens/login_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SplachScreen(),);
  }
}
