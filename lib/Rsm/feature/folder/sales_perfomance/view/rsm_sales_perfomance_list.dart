// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/customTextField.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
// import 'package:prabhusteels/core/widgets/sales_perfomance_card.dart';
// import 'package:prabhusteels/Rsm/feature/unwanted_file/sales_perfomance/view/rsm_total_sales_filter.dart';
// import 'package:prabhusteels/Rsm/feature/unwanted_file/sales_perfomance/view/rsm_detailed_sales_perfomance.dart';

// class RsmSalesPerfomanceList extends StatelessWidget {
//   const RsmSalesPerfomanceList({super.key});
//   static const routeName = "/rsmSalesPerfomanceList";
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           CusttomCommonAppBAr(appBArName: "Sales Performance",
//            trailingIcon: Icons.list,
//             trailingPress: () {
//               RsmsalesperformancefilterbottomSheet();
//             },
//           ),
//           Expanded(
//               child: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                   horizontal: AppSpacings.marginWidth,
//                   vertical: AppSpacings.marginHeight),
//               child: Column(
//                 children: [
//                   textField(),
//                   gap2,
//                   AppTexts.fw4fz4(
//                       "Below is the list of Sales Executives and Area Sales Officers along with their performance.",
//                       fontSize: 12.sp),
//                   gap2,
//                   ReusableListViewBuilder(
//                     itemList: ["22", "ww"],
//                     itemBuilder: (context, index) {
//                       return SalesPerfomanceCard(
//                         activityCount: "03",
//                         onTap: () {
//                           Get.toNamed(RsmDetailedSalesPerfomance.routeName);
//                         },
//                         leadsCount: "05",
//                         ordersCount: "09",
//                         manager: "THrissur",
//                         salesCode: "Don-123456 ",
//                       );
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ))
//         ],
//       ),
//     );
//   }
// }
