// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/Dsm/feature/unwanted_file/all_orders/view/listallorderscard.dart';
// import 'package:prabhusteels/Rsm/feature/unwanted_file/allorder/all_orders_detailed_view.dart';
// import 'package:prabhusteels/Rsm/feature/unwanted_file/allorder/rsmallorderfilter.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/peromance_card.dart';

// class RsmAllOdersListScreen extends StatelessWidget {
//   RsmAllOdersListScreen({super.key});
//   static const routeName = "/rsmAllOdersListScreen";
//   List<String> statusList = ["Pending", "Deliverd", "Dispatched"];
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           CusttomCommonAppBAr(
//             appBArName: "All Orders",
//             trailingIcon: Icons.list,
//             trailingPress: () {
//               RsmAllorderbottomSheet();
//             },
//           ),
//           Expanded(
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: EdgeInsets.symmetric(
//                     horizontal: AppSpacings.marginWidth,
//                     vertical: AppSpacings.marginHeight),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     gap2,
//                     dsmtextField(),
//                     gap2,
//                     AppTexts.heading("January 8,2025",
//                         fontSize: 18.sp, fontWeight: FontWeight.w600),
//                     gap2,
//                     AppTexts.fw4fz4(
//                         "View all orders created by DSMs and ASOs currently active in your region.",
//                         fontSize: 12.sp),
//                     gap2,
//                     Row(
//                       children: [
//                         Expanded(
//                           child: PerfomanceCard(
//                             name: "Total Sales",
//                             value: "03",
//                           ),
//                         ),
//                         SizedBox(
//                           width: 10,
//                         ),
//                         Expanded(
//                           child: PerfomanceCard(
//                             name: "Dispatched",
//                             value: "04",
//                           ),
//                         ),
//                       ],
//                     ),
//                     gap2,
//                     Row(
//                       children: [
//                         Expanded(
//                           child: PerfomanceCard(
//                             name: "Delivered",
//                             value: "03",
//                           ),
//                         ),
//                         SizedBox(
//                           width: 10,
//                         ),
//                         Expanded(
//                           child: PerfomanceCard(
//                             name: "Total orders",
//                             value: "10",
//                           ),
//                         ),
//                       ],
//                     ),
//                     gap2,
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         AppTexts.heading("All Orders",
//                             fontSize: 18.sp, fontWeight: FontWeight.w600),
//                       ],
//                     ),
//                     gap2,
//                     GestureDetector(
//                       onTap: () {
//                         Get.toNamed(RsmAllOrdersDetailedViewScreen.routeName);
//                       },
//                       child: Column(
//                         children: [
//                           ListView.builder(
//                             shrinkWrap: true,
//                             physics: ScrollPhysics(),
//                             itemCount: statusList.length,
//                             itemBuilder: (context, index) =>
//                                 DsmListallorderscard(
//                               onTap: () {
//                                 Get.toNamed(
//                                     RsmAllOrdersDetailedViewScreen.routeName);
//                               },
//                               status: statusList[index],
//                             ),
//                           )
//                         ],
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }

// TextFormField dsmtextField() {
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
