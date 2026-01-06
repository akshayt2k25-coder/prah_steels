// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
// import 'package:prabhusteels/Rsm/feature/unwanted_file/total_sales/view/rsmtotal_sales_detailed_view.dart';
// import 'package:prabhusteels/Rsm/feature/unwanted_file/total_sales/view/rsmtotal_sales_filter.dart';


// class RsmTotalSalesList extends StatelessWidget {
//   const RsmTotalSalesList({super.key});
//   static const routeName = "/rsmtotalSalesList";
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           CusttomCommonAppBAr(
//             appBArName: "Total Sales",
//             trailingIcon: Icons.list,
//             trailingPress: () {
//               RsmtotalsalesfilterbottomSheet();
//             },
//           ),
//           Expanded(
//               child: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                   horizontal: AppSpacings.marginWidth,
//                   vertical: AppSpacings.marginHeight),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   rsmtextField(),
//                   gap2,
//                   AppTexts.semiboldMediumHeading("January 8, 2026",
//                       fontSize: 18.sp),
//                   gap2,
//                   AppTexts.fw4fz4(
//                     "Total Sales Amount",
//                   ),
//                   AppTexts.heading1("$rupee 34,000,00.00",
//                       fontSize: 34.5.sp, color: AppColors.green),
//                   gap2,
//                   AppTexts.heading("Area sales officer",
//                       fontSize: 16.sp, color: AppColors.hintTextGrey),
//                   ReusableListViewBuilder(
//                     itemList: ["", ""],
//                     itemBuilder: (context, index) => TotalSalesCard(
//                       employeeName: "Deepak - 12345",
//                       totalSales: "78,000.00",
//                       onTAp: () {
//                         Get.toNamed(RsmTotaleSalesDetailedView.routeName);
//                       },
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

// class TotalSalesCard extends StatelessWidget {
//   final String employeeName;
//   final String totalSales;
//   final Function onTAp;
//   const TotalSalesCard({
//     super.key,
//     required this.employeeName,
//     required this.totalSales,
//     required this.onTAp,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         onTAp();
//       },
//       child: Padding(
//         padding: EdgeInsets.symmetric(vertical: 12.h),
//         child: Row(
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 AppTexts.fw4fz4("Employee Name",
//                     fontSize: 10.sp, color: AppColors.secondaryLightText),
//                 SizedBox(
//                   height: 5.h,
//                 ),
//                 AppTexts.fw4fz4(
//                   employeeName,
//                 ),
//               ],
//             ),
//             Spacer(),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 AppTexts.fw4fz4("Total Sales",
//                     fontSize: 10.sp, color: AppColors.secondaryLightText),
//                 SizedBox(
//                   height: 5.h,
//                 ),
//                 AppTexts.fw4fz4(
//                   "$rupee $totalSales",
//                 ),
//               ],
//             ),
//             Spacer(),
//             Icon(Icons.arrow_forward)
//           ],
//         ),
//       ),
//     );
//   }
// }


// TextFormField rsmtextField() {
//   return TextFormField(
//     decoration: InputDecoration(
//       prefixIcon: Icon(
//         Icons.search,
//         color: AppColors.hintTextGrey,
//       ),
//       hintText: "Search by Employee name,ID",
//       hintStyle: AppTextStyles.inputHintText.copyWith(fontSize: 14.sp),
//       contentPadding:
//           EdgeInsets.symmetric(vertical: 2, horizontal: AppSpacings.small10.w),
//       enabledBorder: OutlineInputBorder(
//           borderSide: BorderSide(
//             color: AppColors.hintTextGrey,
//             width: 1.0,
//           ),
//           borderRadius: BorderRadius.circular(12.r)),
//       border: OutlineInputBorder(
//           borderSide: BorderSide(
//             color: AppColors.hintTextGrey,
//             width: 1.0,
//           ),
//           borderRadius: BorderRadius.circular(12.r)),
//     ),
//   );
// }
