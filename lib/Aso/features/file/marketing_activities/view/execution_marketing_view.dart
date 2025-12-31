// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/app_button.dart';
// import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
// import 'package:prabhusteels/Dsm/constants_dsm/widget/custom_attachment_widget.dart';
// import 'package:prabhusteels/Dsm/constants_dsm/widget/rectangular_centerIcon.dart';
// import 'package:prabhusteels/Se/core/widget/new_input_card.dart';


// class ExecutionMarketingViewScreen extends StatelessWidget {
//   const ExecutionMarketingViewScreen({super.key});
//   static const routeName = "/executionMarketingViewScreen";

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           CusttomCommonAppBAr(appBArName: "Execution"),
//           Expanded(
//               child: Padding(
//             padding: EdgeInsets.symmetric(
//                 horizontal: AppSpacings.marginWidth,
//                 vertical: AppSpacings.marginHeight),
//             child: SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   CommonCurvedContentContainer(
  //  backgroundColor: AppColors.primary,
//children: [
//                     rowTextsCommon("Employee ID", "Employee Name",
//                         leftTextStyle: AppTextStyles.leftRowTextCommon.copyWith(
//                             fontSize: 10.sp,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.hintTextGrey),
//                         rightTextStyle: AppTextStyles.leftRowTextCommon
//                             .copyWith(
//                                 fontSize: 10.sp,
//                                 fontWeight: FontWeight.w400,
//                                 color: AppColors.hintTextGrey)),
//                     rowTextsCommon("ID1234567", "John Smith",
//                         leftTextStyle: AppTextStyles.leftRowTextCommon.copyWith(
//                             fontSize: 12.sp,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.secondary),
//                         rightTextStyle: AppTextStyles.leftRowTextCommon
//                             .copyWith(
//                                 fontSize: 12.sp,
//                                 fontWeight: FontWeight.w400,
//                                 color: AppColors.secondary),
//                         padding: EdgeInsets.zero),
//                   ]),
//                   gap2,
//                   rowTextsCommon("Dealer Name", "ABC STEELS"),
//                   rowTextsCommon("Phone", "9087654321"),
//                   rowTextsCommon("District", "Thrissur"),
//                   rowTextsCommon("Category", "POP Items"),
//                   rowTextsCommon("Tpe of items", "Team Shirt"),
//                   rowTextsCommon("Requested Quantity", "30"),
//                   rowTextsCommon("Delivered Quantity", "ABC STEELS"),
//                   rowTextsCommon("Requested Amount", "$rupee 50,000.00"),
//                   rowTextsCommon("Approved Amount", "$rupee 50,000.00"),
//                   NewInputCard(
//                     controller: TextEditingController(),
//                     title: "Venue",
//                     label: "Enter Venue Name/Hotel/PDP/Delivery Vehicle",
//                   ),
//                   gap2,
//                   NewInputCard(
//                     label: "50,000.00",
//                     showValidator: true,
//                     prefixIcon: RectangularCentericon(
//                       isIcon: true,
//                       icon: Icons.currency_rupee_rounded,
//                     ),
//                     validatorMessage: "Enter advance amount",
//                     controller: TextEditingController(),
//                     title: "Advance Amount", height: 80,
//                     validator: (value) {
//                       return null;
//                     },
//                     // maxLines: 3,
//                   ),
//                   gap2,
//                   Row(
//                     children: [
//                       Expanded(
//                         child: NewInputCard(
//                           label: "DD/MM/YYY",
//                           showValidator: true, suffixIcon: Icons.calendar_month,
//                           validatorMessage: "Please enter payment date",
//                           controller: TextEditingController(),
//                           title: "Payment Date", height: 80,
//                           validator: (value) {
//                             return null;
//                           },
//                           // maxLines: 3,
//                         ),
//                       ),
//                       Expanded(
//                         child: Container(
//                             // maxLines: 3,
//                             ),
//                       ),
//                     ],
//                   ),
//                   gap2,
//                   NewInputCard(
//                     controller: TextEditingController(),
//                     title: "Remarks",
//                     label: "Enter remarks here",
//                   ),
//                   gap2,
//                   AppTexts.boldHeadingText("Attachments"),
//                    gap2,
//                   CustomAttachmentWidget(),
//                    gap2,
//                    AppButton(text: "Submit")
//                 ],
//               ),
//             ),
//           ))
//         ],
//       ),
//     );
//   }
// }
