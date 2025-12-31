// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:prabhusteels/core/widgets/app_texts.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/Dsm/feature/unwanted_file/activities_summary/view/non_sap_detailed_view.dart';
// import 'package:prabhusteels/Dsm/feature/unwanted_file/activities_summary/view/Dsm_sap_dealer_listcard.dart';

// // ignore: must_be_immutable
// class NonSapdealermeetingListScreen extends StatelessWidget {
//   NonSapdealermeetingListScreen({super.key});
//   static const routeName = "/NonSapdealermeetingListScreen ";
//   List<String> statusList = ["Pending", "Deliverd", "Dispatched"];
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           CusttomCommonAppBAr(
//             appBArName: "Non SAP Dealer Meetings",
//             trailingIcon: Icons.notifications_none,
//             trailingPress: () {},
//           ),
//           gap2,
//           textField(),
//           gap2,
//           greyContentText(
//               "Below is the list of non-SAP dealer visit activities carried out by the sales team."),
//           Expanded(
//               child: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                   horizontal: AppSpacings.marginWidth,
//                   vertical: AppSpacings.marginHeight),
//               child: Column(
//                 children: [
//                   ListView.builder(
//                     shrinkWrap: true,
//                     //physics: Physics(),
//                     itemCount: statusList.length,
//                     itemBuilder: (context, index) =>
//                         Dsm_sap_dealer_Listallorderscard(
//                       onTap: () {
//                         Get.toNamed(DsmDelatedViewScreen.routeName);
//                       },
//                       status: statusList[index],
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

// TextFormField textField() {
//   return TextFormField(
//     decoration: InputDecoration(
//       prefixIcon: Icon(   Icons.search,
//         color: AppColors.hintTextGrey,
//       ),
//       hintText: " Basil-12345",
//       hintStyle: AppTextStyles.inputHintText,
//       contentPadding:
//           EdgeInsets.symmetric(vertical: 2, horizontal: AppSpacings.small10.w),
//       enabledBorder: OutlineInputBorder(
//           borderSide: BorderSide(       color: AppColors.hintTextGrey,
//             width: 1.0,
//           ),
//           borderRadius: BorderRadius.circular(12.r)),
//       border: OutlineInputBorder(
//           borderSide: BorderSide(
//       color: AppColors.hintTextGrey,
//             width: 1.0,
//           ),
//           borderRadius: BorderRadius.circular(12.r)),
//     ),
//   );
// }
