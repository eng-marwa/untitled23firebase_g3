import 'package:flutter/material.dart';

class NotificationDataScreen extends StatelessWidget {
  const NotificationDataScreen({super.key, required this.data});

  final String data;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text(data, style: TextStyle(fontSize: 30))),
    );
  }
}
