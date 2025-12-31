// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/utils/app_validator.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/widgets/app_button.dart';
// import 'package:prabhusteels/Se/core/widget/app_texts.dart';
// import 'package:prabhusteels/Se/core/widget/new_input_card.dart';
// import 'package:prabhusteels/Se/feature/unwanted_file/dealer/controller/dealer_controller.dart';

// class AssignDealerOrderScreen extends StatelessWidget {
//   AssignDealerOrderScreen({super.key});
//   static const routeName = "/AdddealerScreen";
//   DealerController controller = Get.find();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const CusttomCommonAppBAr(appBArName: "Add dealer"),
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
//                   children: [
//                     greyContentText(
//                         "Enter the details of the visited dealer below and submit them to add to your today's trip data."),
//                     gap2,
//                     AppTexts.heading("Dealer Details", fontSize: 16.sp),
//                     gap2,
//                     NewInputCard(
//                       label: "Enter Dealer Name",
//                       showValidator: true,
//                       validatorMessage: "Enter Dealer name",
//                       controller: controller.dealernameController,
//                       title: "Dealer Name", height: 80,
//                       // maxLines: 3,
//                     ),
//                     gap2,
//                     NewInputCard(
//                       label: "Enter Dealer Code",
//                       showValidator: true,
//                       validatorMessage: "Enter Dealer Code",
//                       controller: controller.dealernameController,
//                       title: "Dealer Code", height: 80,
//                       // maxLines: 3,
//                     ),
//                     gap2,
//                     NewInputCard(
//                       label: "Enter Email ID",
//                       showValidator: true,
//                       validatorMessage: "Enter email id",
//                       controller: controller.emailidController,
//                       title: "Email", height: 80,
//                       validator: (value) {
//                         bool emailValidate =
//                             AppValidator.validateMail(value ?? "");
//                         if (value == null || !emailValidate) {
//                           return 'Please enter a valid email';
//                         }
//                         return null;
//                       },
//                       // maxLines: 3,
//                     ),
//                     gap2,
//                     NewInputCard(
//                       label: "Enter the Phone",
//                       showValidator: true,
//                       validatorMessage: "Enter Full Phone",
//                       formatter: true,
//                       controller: controller.phoneController,
//                       title: "Phone", height: 80,
//                       // maxLines: 3,
//                     ),
//                     gap2,
//                     NewInputCard(
//                       label: "Enter Full Address",
//                       showValidator: false,
//                       validatorMessage: "Enter Full Address",
//                       controller: controller.addressController,
//                       title: "Address", height: 80,
//                       // maxLines: 3,
//                     ),
//                     gap2,
//                     AppTexts.heading("Record Visit Details", fontSize: 16.sp),
//                     gap2,
//                     AppTexts.heading("Record ", fontSize: 16.sp),
//                     gap2,
//                     NewInputCard(
//                       label: "Enter your Details here",
//                       showValidator: false,
//                       validatorMessage: "Enter your Details here",
//                       controller: controller.detailController,
//                       maxLines: 3,
//                       title: "Details",
//                       height: 80,
//                       validator: (value) {
//                         return null;
//                       },
//                     ),
//                     gap2,
//                     AppButton(
//                       text: "Submit",
//                       onPressed: () {
//                         // controller.adddealer();
//                       },
//                     )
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
