import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:prabhusteels/Routes/routes.dart';
import 'package:prabhusteels/create_order/create_lead/model/lead_hive.dart';
import 'package:prabhusteels/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/resources/firebase.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:prabhusteels/common_features/splash/view/spalsh_screen.dart';

/// Handle background Firebase messages
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
   FirebaseApi(). showPopup(
          message.data["group_id"] ?? "", message.notification?.body ?? "");
  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform);
  debugPrint("Handling a background message: ${message.messageId}");
  
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Subscribe to global topic
  FirebaseMessaging.instance.subscribeToTopic("all");

  // Background message handler
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // System UI configuration
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: AppColors.secondaryThem, // status bar color
      systemNavigationBarColor: Colors.black, // nav bar color
    ),
  );
  
  //🔑 Hive initialization
  await Hive.initFlutter();
  //Hive.registerAdapter(LeadHiveModelAdapter());
  await Hive.openBox<LeadHiveModel>('offline_leads');

  // Run the app with ScreenUtil
  runApp(ScreenUtilInit(
    designSize: const Size(390, 744),
    minTextAdapt: true,
    splitScreenMode: true,
    builder: (context, child) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
      ]);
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

  /// Initialize custom Firebase notifications
  Future<void> _initializeNotifications() async {
    try {
      await FirebaseApi().initNotification();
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
