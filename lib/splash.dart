import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:untitled23firebase_g3/auth.dart';
import 'package:untitled23firebase_g3/home.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late FirebaseAuth _auth;

  @override
  void initState() {
    _auth = FirebaseAuth.instance;
    _navigateToNextScreen();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Container(color: Colors.blue));
  }

  void _navigateToNextScreen() {
    Timer(Duration(seconds: 3), () {
      if (_auth.currentUser != null) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen()),
        );
      } else {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => AuthScreen()),
        );
      }
    });
  }
}
