// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:prabhusteels/Core/widgets/status_button.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
// import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
// import 'package:prabhusteels/core/widgets/custom_appBar.dart';
// import 'package:prabhusteels/Aso/features/stock_insight/controller/stockinsight_view_controller.dart';

// class StockInsightDetailedView extends StatelessWidget {
//   StockInsightDetailedView({super.key});
//   static const routeName = "/StockInsightDetailedView";
//   StockinsightdetailedscreenController controller = Get.find();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.white,
//       body: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Obx(() {
//               return CusttomCommonAppBAr(
//                 appBArName:
//                     "${controller.viewstockinsight.value.productName.toString()}",
//               );
//             }),
//             Expanded(
//                 child: SingleChildScrollView(
//               child: Padding(
//                 padding: EdgeInsets.symmetric(
//                     horizontal: AppSpacings.marginWidth,
//                     vertical: AppSpacings.marginHeight),
//                 child: Obx(() {
//                   return Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       AppTexts.Subheading("Product Information"),
//                       gap2,
//                       AppTexts.Subtext2("Product Name", fontSize: 10.sp),
//                       gap1,
//                       AppTexts.fw4fz4(
//                           "${controller.viewstockinsight.value.productName.toString() ?? "Unknown"}",
//                           color: AppColors.secondaryThem,
//                           fontWeight: FontWeight.w500),
//                       gap2,
//                       CommonCurvedContentContainer(
//                         backgroundColor: AppColors.primary,
//                         children: [
//                           rowTextsCommon("Brand", "TATA TISCON"),
//                           rowTextsCommon(
//                             "Product Type",
//                             controller.viewstockinsight.value.productType
//                                     .toString()
//                                     .trim() ??
//                                 "Nil",
//                           ),
//                           rowTextsCommon(
//                             "Item Profile",
//                             controller.viewstockinsight.value.itemProfile
//                                     .toString() ??
//                                 "Nil",
//                           ),
//                           rowTextsCommon(
//                             "Thickness",
//                             controller.viewstockinsight.value.itemThickness
//                                     .toString() ??
//                                 "Nil",
//                           ),
//                           rowTextsCommon(
//                             "Primary Group",
//                             controller.viewstockinsight.value.primaryGroup
//                                     .toString() ,
//                             padding: EdgeInsets.zero,
//                           ),
//                         ],
//                       ),
//                       gap2,
//                       AppTexts.Subheading("Stock Information"),
//                       gap2,
//                       CommonCurvedContentContainer(
//                         backgroundColor: AppColors.primary,
//                         children: [
//                           rowTextsCommon(
//                             "Available Stock",
//                             "${controller.viewstockinsight.value.stocks?.stockQuantity.toString()} Ton" ,
//                           ),
//                           rowTextsCommon(
//                             "Last Updated",
//                             controller.viewstockinsight.value.stockUpdatedAt
//                                     .toString() ??
//                                 "",
//                           ),
//                           rowTextsCommon(
//                             "Warehouse Location",
//                             "Thrikakara",
//                           ),
//                           Row(
//                             children: [
//                               Column(
//                                 children: [AppTexts.Subtext("Stock Status")],
//                               ),
//                               Spacer(),
//                               StatusButoon(
//                                   text:
//                                       " ${controller.viewstockinsight.value.stocks?.availabilityStatus.toString() ?? ""}",
//                                   backgroundColor: controller
//                                               .viewstockinsight
//                                               .value
//                                               .stocks
//                                               ?.availabilityStatus ==
//                                           "Low Stock"
//                                       ? AppColors.orange.withOpacity(.1)
//                                       : controller.viewstockinsight.value.stocks
//                                                   ?.availabilityStatus ==
//                                               "Out of Stock"
//                                           ? AppColors.red.withOpacity(.1)
//                                           : AppColors.green.withOpacity(.1),
//                                   textColor: controller.viewstockinsight.value
//                                               .stocks?.availabilityStatus ==
//                                           "Low Stock"
//                                       ? AppColors.orange
//                                       : controller.viewstockinsight.value.stocks
//                                                   ?.availabilityStatus ==
//                                               "Out of Stock"
//                                           ? AppColors.red
//                                           : AppColors.green)
//                             ],
//                           )
//                           // rowTextsCommon(
//                           //   "Stock Status",
//                           //   controller.viewstockinsight.value.stocks
//                           //           ?.availabilityStatus
//                           //           .toString() ??
//                           //       "",
//                           // ),
//                         ],
//                       ),
//                     ],
//                   );
//                 }),
//               ),
//             ))
//           ],
//         ),
//       ),
//     );
//   }
// }
