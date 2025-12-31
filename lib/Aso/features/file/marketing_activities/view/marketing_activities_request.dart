// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/Aso/features/unwanted_file/marketing_activities/view/request_form.dart';
// import 'package:prabhusteels/Aso/features/outstanding_payment/widget/custom_arrow_button.dart';

// class MarketingActivitiesRequestScreen extends StatelessWidget {
//   const MarketingActivitiesRequestScreen({super.key});
//   static const routeName = "/marketingActivitiesRequestScreen";
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           const CusttomCommonAppBAr(appBArName: "Marketing Activities Re..."),
//           Expanded(
//               child: Padding(
//             padding: EdgeInsets.symmetric(
//                 horizontal: AppSpacings.marginWidth,
//                 vertical: AppSpacings.marginHeight),
//             child: Column(
//               children: [
//                 CustomArrowTextbutton(
//                     buttonName: "Request Form",
//                     onTap: () {
//                       Get.to(() => RequestFormScreen());
//                     }),
//                 gap2,
//                 CustomArrowTextbutton(buttonName: "Execution", onTap: () {}),
//                 gap2,
//                 CustomArrowTextbutton(buttonName: "Stock Report", onTap: () {})
//               ],
//             ),
//           ))
//         ],
//       ),
//     );
//   }
// }
