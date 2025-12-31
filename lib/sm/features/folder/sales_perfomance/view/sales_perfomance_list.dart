// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../../../../core/widgets/customTextField.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
// import 'package:prabhusteels/core/widgets/sales_perfomance_card.dart';
// import 'package:prabhusteels/Sm/features/unwanted_folder/sales_perfomance/view/detailed_sales_perfomance.dart';

// class SalesPerfomanceList extends StatelessWidget {
//   const SalesPerfomanceList({super.key});

// static const routeName="/salesPerfomanceList";
//   @override
//   Widget build(BuildContext context) {
//     return  Scaffold(
//       body: Column(
//         children: [
//           CusttomCommonAppBAr(appBArName: "Sales Performance"
//           ),
//           Expanded(child: SingleChildScrollView(child: Padding(
//             padding: EdgeInsets.symmetric(horizontal:AppSpacings.marginWidth,vertical: AppSpacings.marginHeight ),
//             child: Column(
//               children: [
//                 textField(hintText: "Search by Employee name, ID..."),
//                 gap2,
//                 AppTexts.fw4fz4("Below is the list of Sales Executives and Area Sales Officers along with their performance.",fontSize: 12.sp),
//                 gap2,
//                    ReusableListViewBuilder(
//                       itemList: ["22", "ww"],
//                       itemBuilder: (context, index) {
//                         return   SalesPerfomanceCard(
//                           activityCount: "03",
//                           onTap: (){
//                             Get.toNamed(DetailedSalesPerfomance.routeName);

//                           },
//                           leadsCount: "05",
//                           ordersCount: "09",
//                           manager: "District Sales Manager",
//                           salesCode: "Don-123456 ",
//                         );
//                       },
//                     ),


//               ],
              
//             ),
//           ),))
//         ],
//       ),
//     );
//   }
// }