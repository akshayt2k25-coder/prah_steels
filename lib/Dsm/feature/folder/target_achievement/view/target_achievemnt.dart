// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:prabhusteels/Dsm/core/widgets/custom_dropdown.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';

// class DsmTargetAchievementScreen extends StatelessWidget {
//   const DsmTargetAchievementScreen({super.key});
//   //static const routeName = "/dsmTargetAchievementScreen";
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           const CusttomCommonAppBAr(appBArName: "Target & Achievements"),
//           Expanded(
//               child: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                   horizontal: AppSpacings.marginWidth,
//                   vertical: AppSpacings.marginHeight),
//               child: Column(
//                 children: [
//                   CustomDropDownWidget<String>(
//                     title: "",
//                     suffixIconData: Icons.keyboard_arrow_down,
//                     getItemTAble: (ak) => ak,
//                     hintText: "January",
//                     onSuffixIcon: () {},
//                     onChanged: (va) {},
//                     itemList: const ["January", "February", "March"],
//                     selectedItem: "",
//                   ),
//                   gap2,
//                   rowTextsCommon(
//                     "Achievement Percentage",
//                     "85%",
//                     leftTextStyle: GoogleFonts.poppins(
//                         fontSize: 12.sp,
//                         fontWeight: FontWeight.w400,
//                         color: AppColors.secondary.withOpacity(.7)),
//                     rightTextStyle: GoogleFonts.poppins(
//                         fontSize: 12.sp,
//                         fontWeight: FontWeight.w400,
//                         color: AppColors.secondary.withOpacity(.7)),
//                   ),
//                   rowTextsCommon(
//                     "Target",
//                     "50 Ton",
//                     leftTextStyle: GoogleFonts.poppins(
//                         fontSize: 12.sp,
//                         fontWeight: FontWeight.w400,
//                         color: AppColors.secondary.withOpacity(.7)),
//                     rightTextStyle: GoogleFonts.poppins(
//                         fontSize: 12.sp,
//                         fontWeight: FontWeight.w400,
//                         color: AppColors.secondary.withOpacity(.7)),
//                   ),
//                   rowTextsCommon("Achievement", "35 Ton", leftTextStyle: GoogleFonts.poppins(
//                         fontSize: 12.sp,
//                         fontWeight: FontWeight.w400,
//                         color: AppColors.secondary.withOpacity(.7)),
//                     rightTextStyle: GoogleFonts.poppins(
//                         fontSize: 12.sp,
//                         fontWeight: FontWeight.w400,
//                         color: AppColors.secondary.withOpacity(.7)),
//                   ),
//                   rowTextsCommon("Remaining Target", "35 Ton",  leftTextStyle: GoogleFonts.poppins(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w400,
//                           color: AppColors.secondary.withOpacity(.7)),
//                       rightTextStyle: GoogleFonts.poppins(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w400,
//                           color: AppColors.secondary.withOpacity(.7)),
//                       padding: EdgeInsets.zero),
//                 ],
//               ),
//             ),
//           ))
//         ],
//       ),
//     );
//   }
// }
