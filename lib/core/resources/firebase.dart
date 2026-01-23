import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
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

// void showPopup(BuildContext context, String title, String body) {
//   OverlayEntry overlayEntry = OverlayEntry(
//     builder: (context) => Positioned(
//       top: 50, // Adjust the position as needed
//       left: 10,
//       right: 10,
//       child: Material(
//         color: Colors.transparent,
//         child: Container(
//           width: MediaQuery.of(context).size.width - 20,
//           padding: const EdgeInsets.all(10.0),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(10.0),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black26,
//                 blurRadius: 10,
//                 spreadRadius: 1,
//                 offset: Offset(0, 5),
//               ),
//             ],
//           ),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                circleAssetimage("assets/images/app_new_icon.png"),
//                     gap1,
//                   Expanded(
//                     child: Text(
//                       "info91",
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 14.sp,
//                         color: AppColors.text
//                       ),
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ),Text(
//                       "now",
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 14.sp,
//                         color: AppColors.text
//                       ),
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                      Icon( Icons.notifications, color: Colors.grey, size: 13.sp,),
//                 ],
//               ),
//             const  gap1,
//               Text(
//                 body,
//                 style: TextStyle(
//                   fontSize: 16,
//                   color: Colors.black54,
//                 ),
//               ),
//               // SizedBox(height: 10),
//               // Align(
//               //   alignment: Alignment.bottomRight,
//               //   child: TextButton(
//               //     onPressed: () {
//               //       // overlayEntry.remove();
//               //     },
//               //     child:const Text(
//               //       "OK",
//               //       style: TextStyle(
//               //         color: AppColors.primary,
//               //         fontWeight: FontWeight.bold,
//               //       ),
//               //     ),
//               //   ),
//               // ),
//             ],
//           ),
//         ),
//       ),
//     ),
//   );
//   Overlay.of(context)?.insert(overlayEntry);
//   // Automatically remove the popup after a certain duration
//   Future.delayed(Duration(seconds: 2), () {
//     overlayEntry.remove();
//   });
// }

  void showPopup(String data, String body) {
    Get.dialog(
      Align(
        alignment: Alignment.topCenter,
        child: Material(
          color: Colors.transparent,
          child: GestureDetector(
            onTap: () {
              if (Get.isDialogOpen == true) {
                // Get.to(ChatScreen(
                //   selectedGroupId: data,
                // ));
              }
            },
            child: Dismissible(
              key: UniqueKey(),
              direction: DismissDirection.horizontal,
              onDismissed: (direction) {
                // Close the dialog when swiped away
                if (Get.isDialogOpen == true) {
                  Get.back();
                }
              },
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 10.0),
                padding: const EdgeInsets.all(10.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14.r),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      spreadRadius: 1,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 20,
                          backgroundImage: AssetImage("asset/icon/icon.png"),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            "Prabhu Steels",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14.sp,
                              color: AppColors.secondary,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          "Now",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14.sp,
                            color: AppColors.secondary,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        Icon(
                          Icons.notifications,
                          color: Colors.grey,
                          size: 13.sp,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      body,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      barrierDismissible: true,
      barrierColor: Colors.transparent,
    );

    // Automatically dismiss the dialog after 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      if (Get.isDialogOpen == true) {
        Get.back(); // Close the dialog
      }
    });
  }
}
