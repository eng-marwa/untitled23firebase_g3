import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:untitled23firebase_g3/my_app.dart';
import 'package:untitled23firebase_g3/notification_data_screen.dart';

class NotificationHandler {
  static FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  static int counter = 0;

  static Future<void> initialize() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    String? token = await messaging.getToken();
    if (token != null) {
      print('Firebase Messaging Token: $token');
      //register token in your server
    }
    messaging.onTokenRefresh.listen((refreshToken) {
      print('Firebase Messaging Refresh Token: $refreshToken');
      //update token in your server
    });
    await messaging.requestPermission(alert: true, badge: true, sound: true);
    requestPermissions();
  }

  static void handleForegroundMessages() {
    FirebaseMessaging.onMessage.listen((RemoteMessage remoteMessage) {
      print('Received a foreground message: ${remoteMessage.messageId}');
      if (remoteMessage.notification != null) {
        print(
          'Message also contained a notification: ${remoteMessage.notification!.title}',
        );
        print(
          'Message also contained a notification: ${remoteMessage.notification!.body}',
        );
      }
      if (remoteMessage.data.isNotEmpty) {
        print('Message also contained a data: ${remoteMessage.data}');
      }
      NotificationData.remoteMessage = remoteMessage;
      showNotification(remoteMessage);
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage remoteMessage) {
      NotificationData.remoteMessage = remoteMessage;
      print('Message clicked!: ${remoteMessage.messageId}');
      if (remoteMessage.data.isNotEmpty) {
        print('Message also contained a data: ${remoteMessage.data}');
      }
      if (NotificationData.remoteMessage?.data['data'] != null) {
        navigate(NotificationData.remoteMessage!.data['data']);
      }
    });

  }

  static void handleBackgroundMessages() {
    FirebaseMessaging.onBackgroundMessage(_backgroundNotificationHandler);
  }

  static Future<void> requestPermissions() async {
    bool? permission = await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
    if (permission == null || !permission) {
      if (counter < 2) {
        counter++;
        await Future.delayed(const Duration(seconds: 5));
        requestPermissions();
      }
    } else {
      handleForegroundMessages();
      handleBackgroundMessages();
    }
  }

  static void showNotification(RemoteMessage remoteMessage) {
    //Android Initialization
    AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('app_icon');
    //iOS Initialization
    DarwinInitializationSettings iOSSettings = DarwinInitializationSettings();
    InitializationSettings initializationSettings = InitializationSettings(
      android: androidSettings,
      iOS: iOSSettings,
    );
    flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveBackgroundNotificationResponse: _onTabBackgroundNotification,
      onDidReceiveNotificationResponse: (details) {
        NotificationData.remoteMessage?.data['data'] != null
            ? navigate(remoteMessage.data['data'])
            : null;
      },
    );
    //Details for android
    AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'g3_channel_id',
      'g3_channel_name',
      playSound: true,
      enableVibration: true,
      priority: Priority.high,
      importance: Importance.high,
      autoCancel: true,
      enableLights: true,
    );

    //Details for iOS
    DarwinNotificationDetails iOSDetails = DarwinNotificationDetails(
      presentSound: true,
      presentBadge: true,
      presentAlert: true,
    );
    NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iOSDetails,
    );
    flutterLocalNotificationsPlugin.show(
      remoteMessage.hashCode,
      remoteMessage.notification?.title,
      remoteMessage.notification?.body,
      notificationDetails,
    );
  }
}

@pragma('vm:entry-point')
Future<void> _backgroundNotificationHandler(RemoteMessage remoteMessage) async {
  print('Handling a background message: ${remoteMessage.messageId}');
  if (remoteMessage.notification != null) {
    print(
      'Message also contained a notification: ${remoteMessage.notification!.title}',
    );
    print(
      'Message also contained a notification: ${remoteMessage.notification!.body}',
    );
  }
  if (remoteMessage.data.isNotEmpty) {
    print('Message also contained a data: ${remoteMessage.data}');
  }
  NotificationData.remoteMessage = remoteMessage;
  NotificationHandler.showNotification(remoteMessage);
}

void _onTabBackgroundNotification(NotificationResponse details) {
  if (NotificationData.remoteMessage?.data['data'] != null) {
    navigate(NotificationData.remoteMessage!.data['data']);
  }
}

void navigate(String data) {
  BuildContext context = navigatorKey.currentContext!;
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => NotificationDataScreen(data: data)),
  );
}

class NotificationData {
  static RemoteMessage? remoteMessage;
}
