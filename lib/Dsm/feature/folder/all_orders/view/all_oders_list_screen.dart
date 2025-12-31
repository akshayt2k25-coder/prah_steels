// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/Dsm/feature/unwanted_file/all_orders/view/all_order_filter.dart';
// import 'package:prabhusteels/Dsm/feature/unwanted_file/all_orders/view/all_orders_detailed_view.dart';
// import 'package:prabhusteels/Dsm/feature/unwanted_file/all_orders/view/listallorderscard.dart';

// class DsmAllOdersListScreen extends StatelessWidget {
//   DsmAllOdersListScreen({super.key});
//   static const routeName = "/dsmallOdersListScreen";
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
//               AllorderbottomSheet();
//             },
//           ),
//           GestureDetector(
//             onTap: () {
//               Get.toNamed(DsmAllOrdersDetailedViewScreen.routeName);
//             },
//             child: Expanded(
//                 child: SingleChildScrollView(
//               child: Padding(
//                 padding: EdgeInsets.symmetric(
//                     horizontal: AppSpacings.marginWidth,
//                     vertical: AppSpacings.marginHeight),
//                 child: Column(
//                   children: [
//                     ListView.builder(
//                       shrinkWrap: true,
//                       physics: ScrollPhysics(),
//                       itemCount: statusList.length,
//                       itemBuilder: (context, index) => DsmListallorderscard(
//                         onTap: () {
//                           Get.toNamed(DsmAllOrdersDetailedViewScreen.routeName);
//                         },
//                         status: statusList[index],
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//             )),
//           )
//         ],
//       ),
//     );
//   }
// }
