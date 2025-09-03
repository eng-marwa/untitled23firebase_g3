import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:untitled23firebase_g3/firebase_options.dart';
import 'package:untitled23firebase_g3/my_app.dart';
import 'package:untitled23firebase_g3/notification_handler.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  NotificationHandler.initialize();
  runApp(const MyApp());
}
