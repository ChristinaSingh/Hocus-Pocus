import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'dart:io';
import 'package:timezone/data/latest.dart' as tz;

import 'app/common/theme_data.dart';
import 'app/modules/language/controllers/language_controller.dart';
import 'app/routes/app_pages.dart';
import 'app/translations/app_translations.dart';
import 'firebase_options.dart';

const AndroidNotificationChannel channel = AndroidNotificationChannel(
  'high_importance_channel',
  'High Importance Notifications',
  importance: Importance.high,
);

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print('Background message: ${message.messageId}');
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ── Storage (must be first) ───────────────────────────────
  await GetStorage.init();

  // ── Timezone ──────────────────────────────────────────────
  tz.initializeTimeZones();

  // ── Intl locales (Turkish month names etc.) ───────────────
  await initializeDateFormatting('tr_TR');
  await initializeDateFormatting('en_US');

  // ── Firebase ──────────────────────────────────────────────
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // ── AdMob (Android only) ──────────────────────────────────
  if (Platform.isAndroid) {
    final initStatus = await MobileAds.instance.initialize();
    initStatus.adapterStatuses.forEach((adapter, status) {
      debugPrint('[AdMob] $adapter → ${status.state} | ${status.description}');
    });
  }

  // ── System UI ─────────────────────────────────────────────
  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.manual,
    overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
  );

  // ── Push notifications ────────────────────────────────────
  if (Platform.isAndroid) {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    await flutterLocalNotificationsPlugin.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
      ),
      onDidReceiveNotificationResponse: (payload) async {
        print('Notification tapped: ${payload.payload}');
      },
    );

    flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation;
    // AndroidFlutterLocalNotificationsPlugin>()
    //     ?.createNotificationChannel(channel);

    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
          alert: true,
          badge: true,
          sound: true,
        );
  } else {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation;
    // IOSFlutterLocalNotificationsPlugin>()!
    //     .requestPermissions(alert: true, badge: true, sound: true);

    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
          alert: true,
          badge: true,
          sound: true,
        );
  }

  // ── Restore saved locale (falls back to Turkish if none saved) ──
  final Locale savedLocale = LanguageController.savedLocale();

  runApp(
    GetMaterialApp(
      title: 'Hocus-Pocus',
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      debugShowCheckedModeBanner: false,
      theme: MThemeData.themeData(),
      translations: AppTranslations(),
      locale: savedLocale,
      // ← restored from storage
      fallbackLocale: const Locale('en', 'US'),
    ),
  );

  Stripe.publishableKey =
      'pk_test_51T83HbAcQ162kuL7FWHkoN98i72mA2G48sLlY8ftOqxQJZ3BCpcX6MHJOJWTOdxpJTphdlFC6wMWayR5H0JdsmZ600t4Ixw3yw';
}
