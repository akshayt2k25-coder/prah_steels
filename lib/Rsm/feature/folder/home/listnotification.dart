// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';

// class ListNotificationcard extends StatelessWidget {
//   static const routeName = "/ListNotificationcard";
//   final Function? onTap;
//   final String time; 
//   final String notificationText; 
  
//   const ListNotificationcard({
//     super.key, 
//     this.onTap, 
//     required this.time, 
//     required this.notificationText,
//   });
  
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         if (onTap != null) {
//           onTap!();
//         }
//       },
//       child: Column(
//         children: [
//           Row(
//             children: [
//               // Notification Text
//               AppTexts.heading(
//                 notificationText,
//                 fontSize: 12.sp,
                
//               ),
//               Spacer(),
//             ],
//           ),
//               gap1,
//           // Time Display
//           Align(
//             alignment: Alignment.bottomRight,
//             child: AppTexts.fw4fz4(
//               time,
//               fontSize: 10.sp, 
//               color: AppColors.secondary.withOpacity(.7),
//             ),
//           ),
//              gap1,
//           // Divider line
//           Divider(
//             thickness: 1,
//           )
//         ],
//       ),
//     );
//   }
// }

// // Use a ListView to display a list of notifications
// class NotificationListView extends StatelessWidget {
//   final List<String> notifications = [
//     "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
//     "Another notification example here.",
//     "Yet another dummy notification for testing purposes."
//   ];

//   final List<String> times = [
//     "2 minutes ago",
//     "5 hours ago",
//     "1 day ago"
//   ];

//    NotificationListView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       itemCount: notifications.length,
//       itemBuilder: (context, index) {
//         return ListNotificationcard(
//           notificationText: notifications[index], 
//           time: times[index], 
//         );
//       },
//     );
//   }
// }
