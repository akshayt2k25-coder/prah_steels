// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
// import 'package:prabhusteels/Dsm/constants_dsm/widget/app_button.dart';

// class CheckCreditLimitScreen extends StatefulWidget {
//   const CheckCreditLimitScreen({super.key});
//   static const routeName = "/CheckCreditLimitScreen";
//   @override
//   State<CheckCreditLimitScreen> createState() => _CheckCreditLimitScreenState();
// }

// class _CheckCreditLimitScreenState extends State<CheckCreditLimitScreen> {
//   String selectedName = "";
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           CusttomCommonAppBAr(appBArName: "Check Credit Limit"),
//           Expanded(
//               child: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                   horizontal: AppSpacings.marginWidth,
//                   vertical: AppSpacings.marginHeight),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   AppTexts.boldHeadingText("Dealer Credit Overview"),
//                   gap2,
//                   CustomDropDownWidget<String>(
//                     title: "Dealer Name",
//                     suffixIconData: Icons.keyboard_arrow_down,
//                     getItemTAble: (ak) => ak,
//                     hintText: "Select Dealer",
//                     onSuffixIcon: () {},
//                     onChanged: (va) {
//                       setState(() {
//                         selectedName = va ?? "";
//                       });
//                     },
//                     itemList: const ["ABC STEELS", "non-business"],
//                     selectedItem: "",
//                   ),
//                   gap2,
//                   gap2,
//                   if (selectedName.isEmpty) ...[
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         AppButton(
//                           text: "Check Credit",
//                           width: 200.w,
//                           borderRadius: 30.r,
//                         ),
//                       ],
//                     ),
//                     SizedBox(
//                       height: MediaQuery.of(context).size.height / 5,
//                     ),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         AppTexts.fw4fz4(
//                             "No credit reports available. Select a dealer\n to view details.",
//                             fontSize: 12.sp,
//                             color: AppColors.secondary.withOpacity(.7)),
//                       ],
//                     )
//                   ] else ...[
//                     AppTexts.semiboldMediumHeading("Credit Limit Details"),
//                     gap2,
//                   ]
//                 ],
//               ),
//             ),
//           ))
//         ],
//       ),
//     );
//   }
// }
