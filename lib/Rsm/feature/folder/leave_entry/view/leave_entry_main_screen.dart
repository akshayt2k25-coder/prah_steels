// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/Rsm/feature/unwanted_file/leave_entry/widgets/leaves_cards.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/app_button.dart';
// import 'package:prabhusteels/Dsm/core/widgets/new_input_card.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/Dsm/core/widgets/custom_dropdown.dart';
// import 'package:prabhusteels/Dsm/constants_dsm/network/custom_row_checked_box.dart';

// class RsmLeaveEntryMainScreen extends StatelessWidget {
//   const RsmLeaveEntryMainScreen({super.key});
//   static const routeName = "/rsmleaveEntryMainScreen";
//   @override
//   Widget build(BuildContext context) {
//     List<LeavesModel> previousLeaves = [
//       LeavesModel(
//           date: "12-Nov-2024 - 13-Nov-2024",
//           days: "Full Day",
//           leaveType: "Casual Leave",
//           status: "Pending",
//           reason:
//               "Lorem Ipsum is simply dummy text of the printing and typesetting industry."),
//       LeavesModel(
//           date: "12-Nov-2024 - 13-Nov-2024",
//           days: "Full Day",
//           leaveType: "Casual Leave",
//           status: "Approved",
//           reason:
//               "Lorem Ipsum is simply dummy text of the printing and typesetting industry."),
//       LeavesModel(
//           date: "12-Nov-2024 - 13-Nov-2024",
//           days: "Full Day",
//           leaveType: "Casual Leave",
//           status: "Rejected",
//           reason:
//               "Lorem Ipsum is simply dummy text of the printing and typesetting industry."),
//     ];
//     return Scaffold(
//       body: Column(
//         children: [
//           const CusttomCommonAppBAr(appBArName: "Leave Entry"),
//           Expanded(
//               child: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                   horizontal: AppSpacings.marginWidth,
//                   vertical: AppSpacings.marginHeight),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 children: [
//                   CustomDropDownWidget<String>(
//                     title: "Leave Type",
//                     suffixIconData: Icons.keyboard_arrow_down,
//                     getItemTAble: (ak) => ak,
//                     hintText: "Casual Leave",
//                     onSuffixIcon: () {},
//                     onChanged: (va) {},
//                     itemList: const ["business", "non-business"],
//                     selectedItem: "",
//                   ),
//                   gap2,
//                   Row(
//                     children: [
//                       Expanded(
//                         child: NewInputCard(
//                           label: "DD/MM/YYY",
//                           showValidator: true,
                          
//                           suffixIcon: Icons.calendar_month,
//                           validatorMessage: "Please enter Date",
//                           controller: TextEditingController(),
//                           title: "From Date", height: 80,
//                           validator: (value) {
//                             return null;
//                           },
//                           // maxLines: 3,
//                         ),
//                       ),
//                       SizedBox(
//                         width: AppSpacings.marginWidth,
//                       ),
//                       Expanded(
//                         child: NewInputCard(
//                           label: "DD/MM/YYY",
//                           showValidator: true,
//                           suffixIcon: Icons.calendar_month,
//                           validatorMessage: "Please enter Date",
//                           controller: TextEditingController(),
//                           title: "To Date", height: 80,
//                           validator: (value) {
//                             return null;
//                           },
//                           // maxLines: 3,
//                         ),
//                       ),
//                     ],
//                   ),
//                   gap2,
//                   AppTexts.fw4fz4("Option to Select", fontSize: 12.sp),
//                   gap2,
//                   Row(
//                     children: [
//                       RoundCheckbox(
//                         text: "Full Day",
//                       ),
//                       SizedBox(
//                         width: 30.w,
//                       ),
//                       RoundCheckbox(
//                         text: "Half Day",
//                       ),
//                     ],
//                   ),
//                   gap2,
//                   NewInputCard(
//                     label: "Enter your reason",
//                     showValidator: true,
//                     validatorMessage: "Please enter Phone",
//                     controller: TextEditingController(),
//                     title: "Reason",
//                     height: 90,
//                     validator: (value) {
//                       return null;
//                     },
//                     maxLines: 4,
//                   ),
//                   SizedBox(
//                     height: AppSpacings.xSmall.w,
//                   ),
//                   AppTexts.fw4fz4("Max 100 words", fontSize: 10.sp),
//                   gap2,
//                   const Row(
//                     children: [
//                       Expanded(child: SizedBox()),
//                       Expanded(child: AppButton(text: "Apply"))
//                     ],
//                   ),
//                   gap2,
//                   AppTexts.heading1("Previous Leaves", fontSize: 16.sp),
//                   // gap2,
//                   ListView.builder(
//                     shrinkWrap: true,
//                     physics: ScrollPhysics(),
//                     padding: EdgeInsets.zero,
//                     itemCount: previousLeaves.length,
//                     itemBuilder: (context, index) => LeavesCards(
//                       date: previousLeaves[index].date,
//                       days: previousLeaves[index].days,
//                       leaveType: previousLeaves[index].leaveType,
//                       reason: previousLeaves[index].reason,
//                       status: previousLeaves[index].status,
//                       isDivider:
//                           index == previousLeaves.length - 1 ? false : true,
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           ))
//         ],
//       ),
//     );
//   }
// }
