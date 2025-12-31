// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/Core/widgets/app_button.dart';
// import 'package:prabhusteels/Sm/features/sales_overview/widget/Round_checkbox_four_option.dart';


// void AllroundcheckboxbottomSheet() {
//   Get.bottomSheet(
//     SingleChildScrollView(
//       child: Container(
//         height: 600.h,
//         padding: EdgeInsets.symmetric(
//             horizontal: AppSpacings.marginWidth, vertical: 20.h),
//         decoration: BoxDecoration(
//           color: AppColors.primary,
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(12.r),
//             topRight: Radius.circular(12.r),
//           ),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             RoundCheckboxFourOption(
//               heading2: "Lead Type",
//               option1: "All",
//               option2: "Open",
//               option3: "Won",
//               option4: "Lost",
//              // selectedValue: "All", // 👈 Add this line
//               onChanged: (selectedValue) {
//                 print("Selected: $selectedValue");
//               },
//             ),
//             gap2,
//             RoundCheckboxFourOption(
//               heading2: "Customer Type",
//               option1: "All",
//               option2: "ACE",
//               option3: "IHB",
//               option4: "MITR",
//              // selectedValue: "All", 
//               onChanged: (selectedValue) {
//                 print("Selected: $selectedValue");
//               },
//             ),
//             gap2,
//             AppButton(
//               text: "Submit",
//               backgroundColor: AppColors.secondaryThem,
//               onPressed: () {
//                 // submit logic here
//               },
//             ),
//             gap2,
//           ],
//         ),
//       ),
//     ),
//   );
// }
