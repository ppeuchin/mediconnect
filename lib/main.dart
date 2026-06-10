import 'package:flutter/material.dart';
import 'package:mediconnect/screens/chat.dart';
import 'package:mediconnect/screens/home.dart';
import 'package:mediconnect/screens/login.dart';
import 'package:mediconnect/screens/register.dart';
import 'package:mediconnect/screens/splash.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(fontFamily: 'Poppins'),
      initialRoute: '/',
      routes: {
        '/' : (context) => Splash(),
        '/home' : (context) => Home(),
        '/login' : (context) => Login(),
        '/register' : (context) => Register(),
        '/chat' : (context) => Chat(),
      },
    );
  }
}
