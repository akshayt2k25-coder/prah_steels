import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/shared_preferences_data_provider.dart';

// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   await Firebase.initializeApp();
//   debugPrint("Handling a background message: ${message.messageId}");1
// }

class FirebaseApi {
  // final BuildContext context;
  // FirebaseApi(this.context);
  static String? fcmToken;
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  late final _preferences = SharedPreferencesDataProvider();
  Future<void> initNotification() async {
 
    debugPrint("Permission requested");

    debugPrint("Auto-init enabled");

  
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    debugPrint("User granted permission: ${settings.authorizationStatus}");

    await FirebaseMessaging.instance.setAutoInitEnabled(true);
  await Future.delayed(const Duration(seconds: 2));

      fcmToken = await _firebaseMessaging.getToken();
    debugPrint("FCM token: $fcmToken");

    _preferences.saveFcmToken(fcmToken ?? "");
    
  if (fcmToken != null) {
    await _updateBackendIfLoggedIn(fcmToken!);
  }

  _listenTokenRefresh();
    // FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    debugPrint("Background message handler set");

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint("Foreground Notification: ${message.data}");
      if (message.notification != null) {
        debugPrint("Foreground Notification: ${message.data}");
        // showPopup(context, message.notification?.title ?? "", message.notification?.body ?? "");
        showPopup(
            message.data["group_id"] ?? "", message.notification?.body ?? "");
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint("Notification clicked: ${message.data}");
      // showPopup(context, message.notification?.title ?? "", message.notification?.body ?? "");
      showPopup(
          message.data["group_id"] ?? "", message.notification?.body ?? "");
    });
  }

  void showPopup(String data, String body) {
    Get.generalDialog(
      barrierDismissible: true,
      barrierLabel: "notification",
      barrierColor: Colors.transparent,
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (_, __, ___) {
        return SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Material(
                color: Colors.transparent,
                child: Dismissible(
                  key: UniqueKey(),
                  direction: DismissDirection.horizontal,
                  onDismissed: (_) => Get.back(),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.96),
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.12),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// App Icon
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.secondary.withOpacity(0.2),
                            ),
                          ),
                          child: const CircleAvatar(
                            radius: 22,
                            backgroundImage: AssetImage("asset/icon/icon.png"),
                            backgroundColor: Colors.transparent,
                          ),
                        ),
                        const SizedBox(width: 12),

                        /// Text
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      "Prabhu Steels Sales App",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 15.sp,
                                        color: AppColors.secondary,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Text(
                                    "Now",
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                body,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: Colors.black87,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );

    /// Auto dismiss
    Future.delayed(const Duration(seconds: 5), () {
      if (Get.isDialogOpen == true) Get.back();
    });
  }
  Future<void> _updateBackendIfLoggedIn(String token) async {
  final accessToken = await _preferences.getAccessToken();
  final userType = await _preferences.getUserType();

  if (accessToken != null && userType != null) {
    try {
      await Repository().upDateFcmToken(
        fcmken: token,
        type: userType.toLowerCase(),
      );

      debugPrint("FCM token auto updated to backend");
    } catch (e) {
      debugPrint("FCM auto update failed: $e");
    }
  } else {
    debugPrint("User not logged in, skipping FCM update");
  }
}
void _listenTokenRefresh() {
  FirebaseMessaging.instance.onTokenRefresh.listen((newToken) async {
    debugPrint("FCM Token Refreshed: $newToken");

    fcmToken = newToken;

    await _preferences.saveFcmToken(newToken);

    await _updateBackendIfLoggedIn(newToken);
  });
}


}





