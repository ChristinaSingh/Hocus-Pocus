import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../common/PushNotificationService.dart';
import '../../../data/apis/api_constants/api_key_constants.dart';
import '../../../routes/app_pages.dart';

class SplashScreenController extends GetxController {
  final count = 0.obs;
  final _storage = GetStorage();

  @override
  Future<void> onInit() async {
    super.onInit();

    if (Platform.isAndroid) {
      await notificationSetup();
    } else {
      if (Platform.isIOS) {
        await setupInteractedMessage();
      }
    }

    manageSession();
  }

  Future<void> setupInteractedMessage() async {
    print('Push Notification for ios in foreground.......');
    // Get device token...
    PushNotificationService.getToken();
    // Get any messages which caused the application to open from
    // a terminated state.
    RemoteMessage? initialMessage = await FirebaseMessaging.instance
        .getInitialMessage();

    // If the message also contains a data property with a "type" of "chat",
    // navigate to a chat screen
    if (initialMessage != null) {
      _handleMessage(initialMessage);
    }

    // Also handle any interaction when the app is in the background via a
    // Stream listener
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
  }

  Future<void> _handleMessage(RemoteMessage message) async {
    RemoteNotification? notification = message.notification;
    print('Notification pressed ios:-');
    print('Notification title:-${notification!.title}');
    print('Notification body:-${notification.body}');
    await Future.delayed(const Duration(seconds: 2, milliseconds: 500));
    Get.toNamed(Routes.HOME);
  }

  Future<void> notificationSetup() async {
    var initialzationSettingsAndroid = const AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    var initializationSettings = InitializationSettings(
      android: initialzationSettingsAndroid,
    );
    flutterLocalNotificationsPlugin.initialize(initializationSettings);
    print('Push Notification for android in foreground.......');
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;
      if (notification != null && android != null) {
        flutterLocalNotificationsPlugin.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
              channel.id,
              channel.name,
              //   channel.description,
              color: Colors.white,
              // TODO add a proper drawable resource to android, for now using
              //      one that already exists in example app.
              icon: "@mipmap/ic_launcher",
            ),
          ),
        );
      }
      print('Notification aaaaaaaaaaaaaaaaaaa ::::::::::::::::::::::');
      print(
        'Notification aaaaaaaaaaaaaaaaaaa :::::::::::::::::::::: ${notification!.title}',
      );
      print(
        'Notification aaaaaaaaaaaaaaaaaaa :::::::::::::::::::::: ${notification.body}',
      );
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
      print('Notification pressed:-');
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;
      if (notification != null && android != null) {
        print('Notification pressed:-');
        print('Notification pressed:-${notification.body!}');
        await Future.delayed(const Duration(seconds: 2, milliseconds: 500));
        Get.toNamed(Routes.HOME);
      }
    });
    FirebaseMessaging.instance.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    PushNotificationService.getToken();
  }

  Future<void> manageSession() async {
    await Future.delayed(const Duration(seconds: 2));

    final String? userToken = _storage.read<String>(ApiKeyConstants.token);

    print("User Token::::::::::: $userToken");

    if (userToken != null && userToken.isNotEmpty) {
      Get.offAllNamed(Routes.NAV_BAR);
    } else {
      Get.offAllNamed(Routes.FIRST_CHOOSE_LANGUAGE);
    }
  }

  void increment() => count.value++;
}
