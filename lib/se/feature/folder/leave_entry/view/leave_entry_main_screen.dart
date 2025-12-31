// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import 'package:flutter/material.dart';
// import 'package:prabhusteels/core/widgets/app_button.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
// import 'package:prabhusteels/Se/core/widget/new_input_card.dart';
// import 'package:prabhusteels/Se/core/network/custom_row_checked_box.dart';
// import 'package:prabhusteels/Se/feature/unwanted_file/leave_entry/controller/leave_entry_controller.dart';
// import 'package:prabhusteels/Se/feature/unwanted_file/leave_entry/model/model_leavetype.dart';
// import 'package:prabhusteels/Se/feature/unwanted_file/leave_entry/widgets/leaves_cards.dart';


// class LeaveEntryMainScreen extends StatefulWidget {
//   const LeaveEntryMainScreen({super.key});
//   static const routeName = "/leaveEntryMainScreen";

//   @override
//   State<LeaveEntryMainScreen> createState() => _LeaveEntryMainScreenState();
// }

// class _LeaveEntryMainScreenState extends State<LeaveEntryMainScreen> {
//   @override
//   Widget build(BuildContext context) {
//     LeaveEntryController controller = Get.find();
//     return Scaffold(
//       backgroundColor: AppColors.white,
//       body: Column(
//         children: [
//           const CusttomCommonAppBAr(appBArName: "Leave Entry"),
//           Expanded(
//               child: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                   horizontal: AppSpacings.marginWidth,
//                   vertical: AppSpacings.marginHeight),
//               child: Form(
//                 key: controller.formKey,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     Obx(() {
//                       return CustomDropDownWidget<ModelLeavetype>(
//                         title: "Leave Type",
//                         isValidator: true,
                
//                         suffixIconData: Icons.keyboard_arrow_down,
//                         getItemTAble: (ak) => ak.leaveType ?? "",
//                         // hintText: "Leave Type",
//                         onSuffixIcon: () {},
//                         onChanged: (va) {
//                           controller.selectleave(va!);
//                         },
//                         itemList: controller.leavetype.value,
//                         selectedItem: controller.model_leavetype.value,
//                       );
//                     }),
//                     gap2,
//                     Row(
//                       children: [
//                         Expanded(
//                           child: PopUpDateFormField(
//                             format: DateFormat('dd-MM-yyyy'),
//                             label: "From date",
//                             hint: "DD/MM/YYYY",
//                             // showValidator: true,
//                             // suffixIcon: Icons.calendar_month,
//                             // validatorMessage: "Please From date ",
//                             controller: controller.FromDateController,
//                             //title: "From Date", height: 80,
//                           ),
//                         ),
//                         SizedBox(
//                           width: AppSpacings.marginWidth,
//                         ),
//                         Expanded(
//                           child: PopUpDateFormField(
//                             format: DateFormat('dd-MM-yyyy'),
//                             label: "To date",
//                             hint: "DD/MM/YYYY",
//                             // suffixIcon: Icons.calendar_month,
//                             // validatorMessage: "Please to date",
//                             controller: controller.ToDateController,
//                             // title: "To Date", height: 80,
//                             //validator: (value) {},
//                           ),
//                         ),
//                       ],
//                     ),
//                     gap2,
//                     AppTexts.fw4fz4("Option to Select", fontSize: 12.sp),
//                     gap2,
//                     Row(
//                       children: [
//                         Obx(() {
//                           return RoundCheckbox(
//                             text: "Full Day",
//                             validater: controller.checkBoxValidator.value,
//                             selected: controller.dayType.value == "full_day",
//                             onChanged: () {
//                               controller.dayType.value = "full_day";
//                               setState(() {});
//                             },
//                           );
//                         }),
//                         SizedBox(
//                           width: 30.w,
//                         ),
//                         Obx(() {
//                           return RoundCheckbox(
//                             text: "Half Day",
//                             selected: controller.dayType.value == "half_day",
//                             validater: controller.checkBoxValidator.value,
//                             onChanged: () {
//                               controller.dayType.value = "half_day";
//                               setState(() {});
//                               // controller.selectedFullDay.value = false;
//                               // controller.selectedHalfDay.value = true;
//                             },
//                           );
//                         }),
//                       ],
//                     ),
//                     gap2,
//                     NewInputCard(
//                       label: "Enter your reason",
//                       showValidator: true,
//                       validatorMessage: "Please enter reason",
//                       controller: controller.ReasonController,
//                       title: "Reason",
//                       height: 90,
//                       maxLines: 4,
//                     ),
//                     SizedBox(
//                       height: AppSpacings.xSmall.w,
//                     ),
//                     Align(
//                         alignment: Alignment.centerRight,
//                         child:
//                             AppTexts.fw4fz4("Max 100 words", fontSize: 10.sp)),
                  
//                     Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Expanded(
//                             child: AppButton(
//                           text: "Apply",
//                           onPressed: () {
//                             controller.Addleaveentry();
//                           },
//                         )),
//                         Expanded(child: SizedBox()),
//                       ],
//                     ),
//                     gap2,
//                     AppTexts.heading1("Previous Leaves", fontSize: 16.sp),
//                     Obx(() {
//                       return ListView.builder(
//                         shrinkWrap: true,
//                         physics: ScrollPhysics(),
//                         padding: EdgeInsets.zero,
//                         itemCount: controller.previousleave.length,
//                         itemBuilder: (context, index) => LeavesCards(
//                           fromdate: controller.previousleave[index].fromDate
//                               .toString(),
//                           todate:
//                               controller.previousleave[index].toDate.toString(),
//                           leaveType: controller
//                               .previousleave[index].leaveType!.name
//                               .toString(),
//                           leaveduration: controller
//                               .previousleave[index].leaveDuration
//                               .toString(),
//                           reason:
//                               controller.previousleave[index].reason.toString(),
//                           status:
//                               controller.previousleave[index].status.toString(),
//                           isDivider:
//                               index == controller.previousleave.length - 1
//                                   ? false
//                                   : true,
//                         ),
//                       );
//                     })
//                   ],
//                 ),
//               ),
//             ),
//           ))
//         ],
//       ),
//     );
//   }
// }
