// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/peromance_card.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/Se/feature/create_lead/widget/all_leads_card.dart';

// class TotalLeadList extends StatelessWidget {
//   TotalLeadList({super.key});
//   static const routeName = "/totalLeadList";
//   List<Map<String, dynamic>> people = [
//     {
//       'id': 'Lead ID 1234567',
//       'status': "Opened",
//       'name': 'Rahul',
//       'date': '12-Nov-2024',
//       "tons": "15"
//     },
//     {
//       'id': 'Lead ID 1234567',
//       'status': "Deal Dropped",
//       'name': 'Rahul',
//       'date': '12-Nov-2024',
//       "tons": "10"
//     },
    
//   ];
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           const CusttomCommonAppBAr(appBArName: "Lead Generated"),
//           Expanded(
//               child: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                   horizontal: AppSpacings.marginWidth,
//                   vertical: AppSpacings.marginHeight),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   //textField(),
//                   //hintText: "Search by Employee name, ID...",
//                   gap2,
//                   AppTexts.fw4fz4(
//                       "Here are the details of today's leads, including their current statuses.",
//                       fontSize: 12.sp,
//                       color: AppColors.secondaryLightText),
//                   gap2,
//                   Row(
//                     children: [
//                       Expanded(
//                         flex: 1,
//                         child: PerfomanceCard(name: "Opened ", value: "03"),
//                       ),
//                       //  SizedBox(width: 60.w,),
//                       PerfomanceCard(
//                         name: "Follow Up ",
//                         value: "03",
//                       ),
//                       SizedBox(
//                         width: 60.w,
//                       ),
//                       PerfomanceCard(name: "Converted ", value: "03"),
//                     ],
//                   ),
//                   gap2,
//                   Row(
//                     children: [
//                       PerfomanceCard(name: "Deal Dropped ", value: "01"),
//                       SizedBox(
//                         width: 60.w,
//                       ),
//                       PerfomanceCard(name: "Total Leads", value: "03"),

//                       // PerfomanceCard(name: "Converted ", value: "03"),
//                     ],
//                   ),

//                   ListView.separated(
//                       padding: EdgeInsets.zero,
//                       shrinkWrap: true,
//                       itemBuilder: (context, index) => AllLeadsCardWidget(
//                             onTap: () {
//                               //Get.toNamed(OpenedLeadScreen.routeName);
//                             },
//                             id: people[index]['id'],
//                             status: people[index]['status'],
//                             name: people[index]['name'],
//                             date: people[index]['date'],
                        
//                           ),
//                       itemCount: people.length,
//                       separatorBuilder: (context, index) =>
//                           people.length - 1 != index
//                               ? Divider(
//                                   thickness: 1,
//                                   color: AppColors.hintTextGrey,
//                                 )
//                               : SizedBox()),
//                 ],
//               ),
//             ),
//           ))
//         ],
//       ),
//     );
//   }
// }
