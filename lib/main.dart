// ignore_for_file: use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:intelligent_eye/pages/admin/home.dart';
import 'package:intelligent_eye/pages/role.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:intelligent_eye/pages/user/home.dart';
import 'package:intelligent_eye/utils/const.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print("Handling a background message: ${message.messageId}");
}

Future<void> main() async {
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    print('Got a message whilst in the foreground!');
    print('Message data: ${message.data}');

    if (message.notification != null) {
      print('Message also contained a notification: ${message.notification}');
    }
  });

  WidgetsFlutterBinding.ensureInitialized();
  Constants.prefs = await SharedPreferences.getInstance();

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  await Firebase.initializeApp();
  runApp(
    MyApp(),
  );
}

class MyApp extends StatelessWidget {
  // final Future<FirebaseApp> _fbApp = Firebase.initializeApp();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.dark,
      debugShowCheckedModeBanner: false,

      //for dark theme
      darkTheme: ThemeData(
          brightness: Brightness.dark,
          appBarTheme: const AppBarTheme(
            color: Color(0xFF1565C0),
          )),
      home: Constants.prefs?.getString("UserType") == "User"
          ? userHome()
          : Constants.prefs?.getString("UserType") == "Admin"
              ? adminHome()
              : RolePage(),
    );
  }
}