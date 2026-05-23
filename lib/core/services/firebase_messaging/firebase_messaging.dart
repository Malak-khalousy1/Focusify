import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';

class FirebaseMessagingService {
  static late FirebaseMessaging firebase;

  static Future<void> init() async {
    firebase = FirebaseMessaging.instance;
    final settings = await firebase.requestPermission();
    log("Firebase messaging settings: $settings");

    await getToken();
  }

  static Future<String?>? getToken() async {
    final token = await firebase.getToken();
    log("Firebase messaging token: $token");
    return token;
  }

  static Future<void> deleteToken() async {
    await firebase.deleteToken();
  }
}
