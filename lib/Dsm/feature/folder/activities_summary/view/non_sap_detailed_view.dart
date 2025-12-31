// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/status_button.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
// import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
// import 'package:prabhusteels/Se/feature/activity/widget/attachment_view_widget.dart';

// class DsmDelatedViewScreen extends StatelessWidget {
//   final String status;
//   final Function? onTap;
//   const DsmDelatedViewScreen({super.key, required this.status, this.onTap});
//   static const routeName = "/DsmdetailedViewScreen";
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           const CusttomCommonAppBAr(appBArName: "Non Sap dealer visit"),
//           Expanded(
//               child: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                   horizontal: AppSpacings.marginWidth,
//                   vertical: AppSpacings.marginHeight),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       AppTexts.fw4fz4(" Activity Status ", fontSize: 12.sp),
//                       Spacer(),
//                       StatusButoon(
//                           text: status,
//                           backgroundColor: status == "Pending"
//                               ? AppColors.orange.withOpacity(.1)
//                               : status == "Dispatched"
//                                   ? AppColors.blue.withOpacity(.1)
//                                   : AppColors.green.withOpacity(.1),
//                           textColor: status == "Pending"
//                               ? AppColors.orange
//                               : status == "Dispatched"
//                                   ? AppColors.blue
//                                   : AppColors.green)
//                     ],
//                   ),
//                   rowTextsCommon(" Completed Date ", " 25-Dec-2024"),
//                   AppTexts.heading(" Activity Details", fontSize: 16.sp),
//                   CommonCurvedContentContainer(
//                     backgroundColor: AppColors.hintTextGrey,
//                     children: [
//                       rowTextsCommon(" Task Name ", " Non SAP Dealer visit"),
//                       rowTextsCommon(
//                         " Assigned By ",
//                         " John Smith",
//                       ),
//                       rowTextsCommon(
//                         " Assigned Date ",
//                         " 20-Dec-2024",
//                       ),
//                       rowTextsCommon(
//                         " Due Date ",
//                         "  25-Dec-2024",
//                       ),
//                     ],
//                   ),
//                   gap2,
//                   AppTexts.fw4fz4(" Instructions ", fontSize: 12.sp),
//                   gap2,
//                   AppTexts.fw4fz4(
//                       "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Loreum IPsum has beedn the industry's standard dummy text ever since.",
//                       fontSize: 14.sp,
//                       color: AppColors.secondaryLightText),
//                   Column(
//                     children: [
//                       AppTexts.heading(" Dealer Details", fontSize: 16.sp),
//                       rowTextsCommon("Dealer Name", "ABC STEELS"),
//                       rowTextsCommon(
//                         "Phone",
//                         "9087654321",
//                       ),
//                       rowTextsCommon(
//                         "Email",
//                         "abcsteels@gmail.com",
//                       ),
//                       AppTexts.fw4fz4("Address",
//                           fontSize: 12.sp,
//                           color: AppColors.secondary.withOpacity(.7)),
//                       gap2,
//                       AppTexts.fw4fz4(
//                           "ABC Steels, 123 Industrial Avenue, Lorem, Thrissur District, Kerala, 680001- India.",
//                           fontSize: 12.sp),
//                     ],
//                   ),
//                   gap2,
//                   gap2,
//                   AppTexts.heading(" Recorded Visit Details", fontSize: 16.sp),
//                   gap2,
//                   AppTexts.fw4fz4(
//                       "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since",
//                       fontSize: 14.sp),
//                   gap2,
//                   AttachmentViewWidget(
//                     imageList: [
//                       "https://s3-alpha-sig.figma.com/img/3b95/f777/08b3045c156b29e687ef8d94fc109a76?Expires=1736726400&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=fxdH~~a381G0d7fau3RGOqI~XjLqdHTYg5akSqWuhKizn09O5Rx45FF-yj2bP42s2HUNQCjCZpB6CwE7Obd7WGzM7aWZeNAddBUsmDDyYK58mI0PRzRtnXUWVK0jjB9q2enlywwbR2L0UotiVsSVFMnH86H-XeLu6nnzCCDBcFrH~t0FHxJPhL6BwQTNCN6ix3kKXdYLIEi8ui3GUyaNLH69uymBgw2~nwbATbJbl--5aVotfKrvcy2bXiALRzyhHoh6qJORWp8QrtVYMaN5nYNPUJrLKbSRu-IZzRrq7wC0CiwceQPXWiy2k1Dur6ik5Kf4E8tgHZiwVulxeGWkPQ__",
//                       "https://s3-alpha-sig.figma.com/img/e2f7/5909/fd887c9d54d17deff6a0851d64443ba5?Expires=1736726400&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=aEs4muIa3eXMeVvSusosr1oFkbQ87niGQuVXA0QCr9Sie1T4ocXnyBPycXFh3lWhS2dGJ7-5QTxzBUcZGeowUuxQqd2ySPryV6j8lbPzkDyjM1Lind6REaoaqvgUywvd9ftGx-UK17cV1ss97YKwn~-ea~mBPQOSVLki1awyWYFLq85W25BSuuloYlNTBO2xeqEU36nwi5RMyEljlBdFBDEOrZN2dLap5DyzQmbTS6hNlrOElDcO3eCWphMLfAzfXypG-fp4m2qloYQOJbP-96rBqe5Tm8kUkRb~bsC4xBCb1QPh-OnoNlEnHxEBYwX8R6tzoJN1zX9yycFEKybkjA__"
//                     ],
//                   ),
//                   gap2
//                 ],
//               ),
//             ),
//           ))
//         ],
//       ),
//     );
//   }
// }
