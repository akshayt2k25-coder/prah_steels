import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/customTextField.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Aso/features/stock_insight/view/stock_insight_list_tile.dart';
import 'package:prabhusteels/Aso/features/stock_insight/controller/stockinsight_controller.dart';

class StockInsightListScreen extends StatelessWidget {
  StockInsightListScreen({super.key});
  static const routeName = "/stockInsightListScreen";
  final StockinsightController controller = Get.find();
  final List<String> statusList = ["Low Stock", "Out-of Stock", "In-Stock"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(
              appBArName: "Stock Insight",
              // trailingPress: () {
              //   StockinsightbottomSheet();
              // },
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacings.marginWidth,
                  vertical: AppSpacings.marginHeight,
                ),
                child: Column(
                  children: [
                    textField(
                      hintText: "Search stock details.....",
                      onChanged: (String searchKey) {
                        final productName =
                            controller.selectedProduct.value.productCode ??
                                "Tata Tiscon";
                                if(searchKey.trim().length>2){
                                   controller.getstockinsight(productName, searchKey);
                                }else if(searchKey.isEmpty){
                                  controller.getstockinsight(productName, searchKey);
                                }
                       
                      },
                    ),
                    gap2,
                    SizedBox(
                      height: 40,
                      child: Obx(() {
                        if (controller.productsList.isEmpty) {
                          return const SizedBox.shrink();
                        }
                        return ListView.separated(
                          scrollDirection: Axis.horizontal,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 10),
                          itemCount: controller.productsList.length,
                          itemBuilder: (context, index) {
                            final data = controller.productsList[index];
                            return Obx(() {
                              final isSelected =
                                  controller.selectedProduct.value == data;
                              return FilterButton(
                                text: data.productName ?? "",
                                onTap: () => controller.selectProductType(data),
                                backgroundColor: isSelected
                                    ? AppColors.secondaryThem
                                    : AppColors.primary,
                                textStyle: TextStyle(
                                  color: isSelected
                                      ? AppColors.white
                                      : AppColors.secondary,
                                ),
                              );
                            });
                          },
                        );
                      }),
                    ),
                    gap2,
                    Expanded(
                      child: Obx(() {
                        if (controller.isBusy.value) {
                          return Center(
                            child: SpinKitDoubleBounce(
                              color: AppColors.secondaryThem,
                            ),
                          );
                        }
                        if (controller.stockinsight.isEmpty) {
                          return Center(
                            child: AppTexts.fw4fz4("No results found."),
                          );
                        }
                        return ReusableListViewBuilder(
                          itemList: controller.stockinsight,
                          itemBuilder: (context, index) {
                            final stockinsightlist =
                                controller.stockinsight[index];
                            return StockInsightDurashineListCard(
                              model: stockinsightlist,
                              status: stockinsightlist.status ?? "",
                              onTap: () {},
                            );
                          },
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),

            // Expanded(
            //   child: SingleChildScrollView(
            //     child: Padding(
            //       padding: EdgeInsets.symmetric(
            //         horizontal: AppSpacings.marginWidth,
            //         vertical: AppSpacings.marginHeight,
            //       ),
            //       child: Column(
            //         children: [
            //           textField(
            //             hintText: "Search stock details.....",
            //             onChanged: (String searchKey) {
            //               final productName =
            //                   controller.selectedProduct.value.productName ??
            //                       "Tata Tiscon";
            //               controller.getstockinsight(productName, searchKey);
            //             },
            //           ),
            //           gap2,
            //           SizedBox(
            //             height: 40,
            //             child: Obx(() {
            //               if (controller.productsList.isEmpty) {
            //                 return const SizedBox.shrink();
            //               }
            //               return ListView.separated(
            //                 scrollDirection: Axis.horizontal,
            //                 separatorBuilder: (_, __) =>
            //                     const SizedBox(width: 10),
            //                 itemCount: controller.productsList.length,
            //                 itemBuilder: (context, index) {
            //                   final data = controller.productsList[index];
            //                   return Obx(() {
            //                     final isSelected =
            //                         controller.selectedProduct.value == data;
            //                     return FilterButton(
            //                       text: data.productName ?? "",
            //                       onTap: () =>
            //                           controller.selectProductType(data),
            //                       backgroundColor: isSelected
            //                           ? AppColors.secondaryThem
            //                           : AppColors.primary,
            //                       textStyle: TextStyle(
            //                         color: isSelected
            //                             ? AppColors.white
            //                             : AppColors.secondary,
            //                       ),
            //                     );
            //                   });
            //                 },
            //               );
            //             }),
            //           ),
            //           gap2,
            //           Obx(() {
            //             if (controller.isBusy.value) {
            //               return Center(
            //                   child: SpinKitDoubleBounce(
            //                 color: AppColors.secondaryThem,
            //               ));
            //             }
            //             if (controller.stockinsight.isEmpty) {
            //               return Center(
            //                 child: AppTexts.fw4fz4("No results found."),
            //               );
            //             }
            //             return ReusableListViewBuilder(
            //               itemList: controller.stockinsight,
            //               itemBuilder: (context, index) {
            //                 final stockinsightlist =
            //                     controller.stockinsight[index];
            //                 return StockInsightDurashineListCard(
            //                   model: stockinsightlist,
            //                   onTap: () {},
            //                   status: stockinsightlist.status ?? "",
            //                 );
            //               },
            //             );
            //           }),
            //         ],
            //       ),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
