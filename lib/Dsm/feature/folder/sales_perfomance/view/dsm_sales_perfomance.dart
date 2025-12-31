// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/widgets/sales_perfomance_card.dart';
// import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';


// class DsmSalesPerfomanceList extends StatelessWidget {
//   const DsmSalesPerfomanceList({super.key});
//   static const routeName = "/dsmSalesPerfomanceList";
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           CusttomCommonAppBAr(appBArName: "Sales Performance",
//            trailingIcon: Icons.list,
//             trailingPress: () {
//             //  DsmsalesperformancefilterbottomSheet();
//             },),
//           Expanded(
//               child: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                   horizontal: AppSpacings.marginWidth,
//                   vertical: AppSpacings.marginHeight),
//               child: Column(
//                 children: [
//                   //textField(hintText: "Search by Employee name, ID..."),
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
//                         //  Get.toNamed(DsmDetailedSalesPerfomance.routeName);
//                         },
//                         leadsCount: "05",
//                         ordersCount: "09",
//                         manager: "District Sales Manager",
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
