// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter/material.dart';
// import 'package:prabhusteels/core/widgets/app_button.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/new_input_card.dart';
// import 'package:prabhusteels/core/widgets/rectangular_centerIcon.dart';
// import 'package:prabhusteels/Aso/features/outstanding_payment/controller/outstanding_payment_view_controller.dart';

// add_commitement() {
//   OutstandingpaymentdetailedscrrenController controller = Get.find();
//   return showDialog(
//     barrierDismissible: false,
//     context: Get.context!,
//     builder: (context) => AlertDialog(
//       contentPadding: EdgeInsets.zero,
//       content: ConstrainedBox(
//         constraints: BoxConstraints(
//           maxHeight: MediaQuery.of(context).size.height * 0.8,
//           maxWidth: 450.w,
//         ),
//         child: SingleChildScrollView(
//           scrollDirection: Axis.vertical,
//           padding:
//               const EdgeInsets.only(top: 10, left: 10, right: 10, bottom: 10),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               AppTexts.semiboldMediumHeading("Add Commitments"),
//               gap22,
//               Form(
//                 key: controller.formKey,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     PopUpDateFormField(
//                       format: DateFormat('dd/MM/yyyy'),
//                       controller: controller.committeddateController,
//                       label: "Committed Date",
//                       onSaved: (newValue) {},
//                       enable: true,
//                     ),
//                     gap22,
//                     NewInputCard(
//                       label: "Enter Amount",
//                       showValidator: true,
//                       formatter: true,
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'This is a mandatory field';
//                         } else if (!controller.isUnderTotalOutstanding()) {
//                           return "Your Outstanding amount reached";
//                         }
//                         return null; // Valid input
//                       },
//                       textInputFormatter: [
//                         FilteringTextInputFormatter.allow(
//                             RegExp(r'^\d*\.?\d*$')),
//                       ],
//                       prefixIcon: RectangularCentericon(
//                         isIcon: true,
//                         icon: Icons.currency_rupee_rounded,
//                       ),
//                       validatorMessage: "Please enter Amount",
//                       controller: controller.amountController,
//                       title: " Amount",
//                       height: 30,
//                     ),
//                     gap22,
//                     Row(
//                       children: [
//                         Expanded(
//                           child: AppButton(
//                             height: 30,
//                             text: "Cancel",
//                             backgroundColor: AppColors.white,
//                             textStyle: AppTextStyles.appButton.copyWith(
//                               color: AppColors.secondary,
//                             ),
//                             onPressed: () {
//                               controller.clear();
//                               controller.commitMentList.refresh();
//                               Get.back();
//                             },
//                           ),
//                         ),
//                         SizedBox(width: 16.w),
//                         Expanded(
//                           child: AppButton(
//                             height: 30,
//                             text: "Update",
//                             backgroundColor: AppColors.secondaryThem,
//                             onPressed: () {
//                               controller.addCommitMentList();
//                             },
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     ),
//   );
// }
