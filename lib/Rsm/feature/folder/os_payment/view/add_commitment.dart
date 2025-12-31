// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/app_button.dart';
// import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/widgets/rectangular_centerIcon.dart';
// import 'package:prabhusteels/Se/core/widget/new_input_card.dart';

// class RsmAddCommitmentScreen extends StatelessWidget {
//   const RsmAddCommitmentScreen({super.key});
//   static const routeName = "/rsmaddCommitmentScreen";
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           CusttomCommonAppBAr(appBArName: "Add Commitment"),
//           Expanded(
//               child: Padding(
//             padding: EdgeInsets.symmetric(
//                 horizontal: AppSpacings.marginWidth,
//                 vertical: AppSpacings.marginHeight),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 rowTextsCommon("OS Amount", "10,000.00",
//                     leftTextStyle: GoogleFonts.poppins(
//                       fontSize: 14.sp,
//                       color: AppColors.secondaryLightText,
//                       fontWeight: FontWeight.w400,
//                     ),
//                     rightTextStyle: GoogleFonts.poppins(
//                       fontSize: 16.sp,
//                       color: AppColors.secondary,
//                       fontWeight: FontWeight.w600,
//                     )),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: NewInputCard(
//                         label: "50,000.00",
//                         showValidator: true,
//                         prefixIcon: RectangularCentericon(
//                           isIcon: true,
//                           icon: Icons.currency_rupee_rounded,
//                         ),

//                         validatorMessage: "Please enter Committed Amount",
//                         controller: TextEditingController(),
//                         title: "Committed Amount", height: 80,
//                         validator: (value) {
//                           return null;
//                         },
//                         // maxLines: 3,
//                       ),
//                     ),
//                     SizedBox(
//                       width: AppSpacings.marginWidth,
//                     ),
//                     Expanded(
//                       child: NewInputCard(
//                         label: "DD/MM/YYYY",
//                         showValidator: true,
//                         suffixIcon: Icons.calendar_month_sharp,
//                         validatorMessage: "Please enter Pay by date",
//                         controller: TextEditingController(),
//                         title: "Pay by Date", height: 80,
//                         validator: (value) {
//                           return null;
//                         },
//                         // maxLines: 3,
//                       ),
//                     ),
//                   ],
//                 ),
//                 gap2,
//                 TextButton.icon(
//                   onPressed: () {},
//                   label: AppTexts.fw4fz4("Add More Settlement"),
//                   icon: const Icon(
//                     Icons.add,
//                     color: AppColors.secondary,
//                   ),
//                   style: TextButton.styleFrom(
//                     padding: EdgeInsets.zero,
//                     tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//                   ),
//                 ),
//                 gap2,
//                 NewInputCard(
//                   label: "Type your message here",
//                   showValidator: true,

//                   validatorMessage: "Please enter remark",
//                   controller: TextEditingController(), maxLines: 4,
//                   title: "Remarks", height: 90.h,
//                   validator: (value) {
//                     return null;
//                   },
//                   // maxLines: 3,
//                 ),
//               ],
//             ),
//           )),
//           Padding(
//             padding: EdgeInsets.symmetric(
//                 horizontal: AppSpacings.marginWidth,
//                 vertical: AppSpacings.marginHeight),
//             child: AppButton(text: "Send"),
//           )
//         ],
//       ),
//     );
//   }
// }
