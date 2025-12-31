// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
// import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
// import 'package:prabhusteels/Se/core/widget/new_input_card.dart';

// class RequestFormScreen extends StatelessWidget {
//   const RequestFormScreen({super.key});
//   static const routeName = "/requestFormScreen";

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           const CusttomCommonAppBAr(appBArName: "Request Form"),
//           Expanded(
//               child: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                   vertical: AppSpacings.marginHeight,
//                   horizontal: AppSpacings.marginWidth),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   CommonCurvedContentContainer(
//                       backgroundColor: AppColors.primary,
//                       children: [
//                         rowTextsCommon("Employee ID", "Employee Name",
//                             leftTextStyle: AppTextStyles.leftRowTextCommon
//                                 .copyWith(
//                                     fontSize: 10.sp,
//                                     fontWeight: FontWeight.w400,
//                                     color: AppColors.hintTextGrey),
//                             rightTextStyle: AppTextStyles.leftRowTextCommon
//                                 .copyWith(
//                                     fontSize: 10.sp,
//                                     fontWeight: FontWeight.w400,
//                                     color: AppColors.hintTextGrey)),
//                         rowTextsCommon("ID1234567", "John Smith",
//                             leftTextStyle: AppTextStyles.leftRowTextCommon
//                                 .copyWith(
//                                     fontSize: 12.sp,
//                                     fontWeight: FontWeight.w400,
//                                     color: AppColors.secondary),
//                             rightTextStyle: AppTextStyles.leftRowTextCommon
//                                 .copyWith(
//                                     fontSize: 12.sp,
//                                     fontWeight: FontWeight.w400,
//                                     color: AppColors.secondary),
//                             padding: EdgeInsets.zero),
//                       ]),
//                   gap2,
//                   CustomDropDownWidget<String>(
//                     title: "Dealer Name",
//                     suffixIconData: Icons.keyboard_arrow_down,
//                     getItemTAble: (ak) => ak,
//                     hintText: "Select Dealer",
//                     onSuffixIcon: () {},
//                     onChanged: (va) {},
//                     itemList: const ["business", "non-business"],
//                     selectedItem: "",
//                   ),
//                   gap2,
//                   NewInputCard(
//                     controller: TextEditingController(),
//                     title: "Phone",
//                     label: "9087654321",
//                   ),
//                   gap2,
//                   NewInputCard(
//                     controller: TextEditingController(),
//                     title: "District",
//                     label: "Thrissur",
//                   ),
//                   gap2,
//                   AppTexts.fw4fz4("Please Select Category", fontSize: 12.sp),
//                   gap2,
//                 ],
//               ),
//             ),
//           ))
//         ],
//       ),
//     );
//   }
// }
