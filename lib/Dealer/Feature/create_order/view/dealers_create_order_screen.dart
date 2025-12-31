// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:prabhusteels/Core/widgets/app_texts.dart';
// import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
// import 'package:prabhusteels/core/widgets/new_input_card.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
// import 'package:prabhusteels/core/widgets/app_button.dart';
// import 'package:prabhusteels/Dealer/Feature/create_order/view/dealers_create_order_detailed_screen.dart';

// class DealersCreateOrderScreen extends StatelessWidget {
//   const DealersCreateOrderScreen({super.key});
//   static const routeName = "/DealersCreateOrderScreen";
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.white,
//       body: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const CusttomCommonAppBAr(appBArName: "Create Order"),
//             Expanded(
//                 child: SingleChildScrollView(
//               child: Padding(
//                 padding: EdgeInsets.symmetric(
//                     horizontal: AppSpacings.marginWidth,
//                     vertical: AppSpacings.marginHeight),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     greyContentText(
//                         "Fill in the details to start your order and review before submission."),
//                     gap2,
//                     CustomDropDownWidget<String>(
//                       title: "Order Type",
//                       suffixIconData: Icons.keyboard_arrow_down,
//                       getItemTAble: (ak) => ak,
//                       hintText: "Retail",
//                       onSuffixIcon: () {},
//                       onChanged: (va) {},
//                       itemList: const ["business", "non-business"],
//                       selectedItem: "",
//                     ),
//                     gap2,
//                     NewInputCard(
//                       title: "Payment Terms",
//                       height: 80,
//                       label: "Select ",
//                       showValidator: true,
//                       validatorMessage: "Please enter product",
//                       controller: TextEditingController(),

//                       validator: (value) {
//                         return null;
//                       },
//                       // maxLines: 3,
//                     ),
//                     gap2,
//                     Row(
//                       children: [
//                         Expanded(
//                           child: NewInputCard(
//                             label: "DD/MM/YYY",
//                             showValidator: true,
//                             suffixIcon: Icons.calendar_month,
//                             validatorMessage: "Please enter date",
//                             controller: TextEditingController(),
//                             title: "Billing Date", height: 80,
//                             validator: (value) {
//                               return null;
//                             },
//                             // maxLines: 3,
//                           ),
//                         ),
//                       ],
//                     ),
//                     gap2,
//                     AppTexts.fw4fz4("Product Type and Quantity",
//                         fontWeight: FontWeight.w500, fontSize: 16.sp),
//                     gap2,
//                     greyContentText(
//                         "Select the type and quantity, then enter the amount to book your order."),
//                     gap2,
//                     CustomDropDownWidget<String>(
//                       title: "Product Category",
//                       suffixIconData: Icons.keyboard_arrow_down,
//                       getItemTAble: (ak) => ak,
//                       hintText: "Select product category",
//                       onSuffixIcon: () {},
//                       onChanged: (va) {},
//                       itemList: const ["business", "non-business"],
//                       selectedItem: "",
//                     ),
//                     gap2,
//                     Row(
//                       children: [
//                         Expanded(
//                           flex: 2,
//                           child: CustomDropDownWidget<String>(
//                             title: "Type",
//                             suffixIconData: Icons.keyboard_arrow_down,
//                             getItemTAble: (ak) => ak,
//                             hintText: "8 mm",
//                             onSuffixIcon: () {},
//                             onChanged: (va) {},
//                             itemList: const ["business", "non-business"],
//                             selectedItem: "",
//                           ),
//                         ),
//                         SizedBox(
//                           width: AppSpacings.marginWidth,
//                         ),
//                       ],
//                     ),
//                     gap2,
//                     CommonCurvedContentContainer(
//                       backgroundColor: AppColors.primary,
//                       children: [
//                         rowTextsCommon(
//                           "Total Quantity",
//                           "23,000",
//                           rightTextStyle: GoogleFonts.poppins(
//                             fontSize: 12.sp,
//                             fontWeight: FontWeight.w500,
//                             color: AppColors.secondary,
//                           ),
//                         ),
//                         rowTextsCommon(
//                           "Total Amount",
//                           "$rupee${"gfchtch"}",
//                           rightTextStyle: GoogleFonts.poppins(
//                             fontSize: 14.sp,
//                             fontWeight: FontWeight.w500,
//                             color: AppColors.secondaryThem,
//                           ),
//                           padding: EdgeInsets.zero,
//                         ),
//                       ],
//                     ),
//                     NewInputCard(
//                       title: "Vechicle Category",
//                       height: 80,
//                       label: "Select Category ",
//                       showValidator: true,
//                       validatorMessage: "Please enter vechicle category",
//                       controller: TextEditingController(),

//                       validator: (value) {
//                         return null;
//                       },
//                       // maxLines: 3,
//                     ),
//                     gap2,
//                     AppTexts.fw4fz4("Additional Information",
//                         fontWeight: FontWeight.w500, fontSize: 16.sp),
//                     gap2,
//                     NewInputCard(
//                       label: "Enter your instruction here",
//                       showValidator: true,
//                       validatorMessage: "Please enter Phone",
//                       controller: TextEditingController(),
//                       title: "Instructions",
//                       height: 90,
//                       maxLines: 3,
//                       validator: (value) {
//                         return null;
//                       },
//                     ),
//                     gap2,
//                     AppButton(
//                       text: "Continue",
//                       onPressed: () {
//                         Get.toNamed(CreateorderDetailedViewScreen.routeName);
//                       },
//                     ),
//                     gap2
//                   ],
//                 ),
//               ),
//             ))
//           ],
//         ),
//       ),
//     );
//   }
// }
