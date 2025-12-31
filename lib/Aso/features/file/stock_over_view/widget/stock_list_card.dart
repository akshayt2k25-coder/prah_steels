// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/Se/core/widget/status_button.dart';

// class StockListCard extends StatelessWidget {
//   final ImageProvider image;
//   final String title;
//   final String subtitle;
//   final String productCode;
//   final String? status;
//   final Widget? trailing;
//   final VoidCallback? onTap;

//   const StockListCard({
//     super.key,
//     required this.image,
//     required this.title,
//     required this.subtitle,
//     this.trailing,
//     this.onTap,
//     required this.productCode,
//      this.status,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         margin: EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
//         padding: EdgeInsets.all(8.0),
//         decoration: BoxDecoration(
//           // color: Colors.white,
//           borderRadius: BorderRadius.circular(12.r),
//           // boxShadow: [
//           //   BoxShadow(
//           //     color: Colors.black12,
//           //     spreadRadius: 1,
//           //     blurRadius: 5,
//           //   ),
//           // ],
//         ),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             ClipRRect(
//               child: Image(
//                 image: image,
//                 width: 75.w,
//                 height: 75.h,
//                 fit: BoxFit.cover,
//               ),
//             ),
//             SizedBox(width: 15.w), // Space between image and text
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       AppTexts.heading(subtitle, fontSize: 16.sp),
//                       Spacer(),
//                      if(status!=null)  StatusButoon(text: status!,backgroundColor:status=="Low Stock"?AppColors.orange.withOpacity(.1):status=="Out of Stock"?AppColors.red.withOpacity(.1):AppColors.green.withOpacity(.1),textColor:status=="Low Stock"?AppColors.orange:status=="Out of Stock"?AppColors.red:AppColors.green,fontSize: 10.sp,  )
                      
//                     ],
//                   ),
//                   AppTexts.fw4fz4(subtitle,
//                       fontWeight: FontWeight.w500,
//                       color: AppColors.secondary.withOpacity(.7)),
//                    gap1,
//                   Row(
//                     children: [
//                       AppTexts.fw4fz4("Product Code:  ",
//                           fontSize: 10.sp,
//                           ),
//                           AppTexts.fw4fz4("1000198",
//                           fontSize: 12.sp,
//                           ),Spacer(),
//                       if(trailing!=null)     trailing!
                       
//                     ],
//                   )
//                 ],
//               ),
//             ),
//             // if (trailing != null) trailing!,
//           ],
//         ),
//       ),
//     );
//   }
// }
