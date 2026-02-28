import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:prabhusteels/Routes/routes.dart';
import 'package:prabhusteels/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/resources/firebase.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:prabhusteels/common_features/splash/view/spalsh_screen.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// 🔔 Notification channel for Android
const AndroidNotificationChannel highImportanceChannel =
    AndroidNotificationChannel(
  'high_importance_channel', // id
  'High Importance Notifications', // name
  description: 'Used for important notifications',
  importance: Importance.max,
  playSound: true,
);

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

/// Handle background messages
/// 
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  debugPrint('Background message received: ${message.messageId}');
  debugPrint('message.notification != null: ${message.notification != null}');

  // Show system notification
  if (message.notification != null) {
    await flutterLocalNotificationsPlugin.show(
      id: message.hashCode,
      title: message.notification?.title,
      body: message.notification?.body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          highImportanceChannel.id,
          highImportanceChannel.name,
          channelDescription: highImportanceChannel.description,
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
          icon: 'ic_notification',
        ),
      ),
    );
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Initialize notification channel
  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(highImportanceChannel);

  // Background handler
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // Subscribe to global topic
  // FirebaseMessaging.instance.subscribeToTopic("all");

  // System UI config
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: AppColors.black,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(ScreenUtilInit(
    designSize: const Size(390, 744),
    minTextAdapt: true,
    splitScreenMode: true,
    builder: (context, child) {
      SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
      return const MyApp();
    },
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    _initializeNotifications();
  }

  Future<void> _initializeNotifications() async {
    try {
      await FirebaseApi().initNotification();

      /// Handle foreground messages
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        debugPrint('Foreground message: ${message.messageId}');
        if (message.notification != null) {
          FirebaseApi().showPopup(
            message.data["group_id"] ?? "",
            message.notification?.body ?? "",
          );
        }
      });

      /// Handle notification clicks
      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        debugPrint('Notification clicked: ${message.messageId}');
        if (message.notification != null) {
          FirebaseApi().showPopup(
            message.data["group_id"] ?? "",
            message.notification?.body ?? "",
          );
        }
      });
    } catch (e, stack) {
      debugPrint("Failed to initialize notifications: $e");
      debugPrintStack(stackTrace: stack);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Prabhu Steels',
      debugShowCheckedModeBanner: false,
      theme: AppThemes.appTheme,
      initialRoute: SplashScreen.routName, 
      getPages: Routes.getPages,
    );
  }
}
