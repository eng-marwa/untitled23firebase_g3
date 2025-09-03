import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:untitled23firebase_g3/home.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  late FirebaseAuth _auth;

  @override
  void initState() {
    _auth = FirebaseAuth.instance;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: Center(child: Column(children: [
      ElevatedButton(onPressed: ()=>_login(email:'marwat@gmail.com',password:'123456789'), child: Text('Login')),
      ElevatedButton(onPressed: ()=>_register(email:'marwa25@gmail.com',password:'123'), child: Text('Register')),
    ],),)),);
  }

  Future<void> _login({required String email, required String password}) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      if (userCredential.user != null) {
        print('Login successful: ${userCredential.user!.email}');
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => HomeScreen(),));
      }
    } on FirebaseAuthException catch (e) {
      print('Login failed: ${e.message} ${[e.code]}');
    }
  }

  Future<void> _register({required String email, required String password}) async {
    try{
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      if(userCredential.user!=null){
        print('Register successful: ${userCredential.user!.email}');
        Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
      }
    }on FirebaseAuthException catch (e) {
      print('Register failed: ${e.message} ${[e.code]}');
    }
  }
}
