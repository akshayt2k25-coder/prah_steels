import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Dealer/feature/payment_history/view/payment_history_list_tile.dart';
import 'package:prabhusteels/Dealer/feature/payment_history/view/payment_history_detailed_screen.dart';
import 'package:prabhusteels/Dealer/feature/payment_history/controller/payment_history_list_controller.dart';

class PaymenthistoryListScreen extends StatelessWidget {
  PaymenthistoryListScreen({super.key});
  PaymentHistoryListController controller = Get.find();
  static const routeName = "/PaymenthistoryListScreen";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(appBArName: "Payment History"),
            Expanded(
                child: SingleChildScrollView(
                    child: Padding(
              padding: EdgeInsets.symmetric(
                  vertical: AppSpacings.marginHeight,
                  horizontal: AppSpacings.marginWidth),
              child: Column(
                children: [
                  SizedBox(
                    height: 40,
                    child: Obx(() {
                      return ListView.separated(
                        scrollDirection: Axis.horizontal,
                        separatorBuilder: (_, __) => const SizedBox(width: 10),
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
                  Obx(() {
                    return controller.productsList.isNotEmpty
                        ? SizedBox(
                            width: MediaQuery.of(context).size.width,
                            height: 45,
                            child: ListView(
                              scrollDirection: Axis.horizontal,
                              children: [
                                FilterButton(
                                    text: "All",
                                    onTap: () {
                                      controller.selectFilter("All");
                                    },
                                    backgroundColor:
                                        controller.filter.value == "All"
                                            ? AppColors.secondaryThem
                                            : AppColors.primary,
                                    textStyle: TextStyle(
                                        color: controller.filter.value == "All"
                                            ? AppColors.white
                                            : AppColors.secondary)),
                                SizedBox(
                                  width: 10.w,
                                ),
                                FilterButton(
                                    text: "Advance Price",
                                    onTap: () {
                                      controller.selectFilter("Advance");
                                    },
                                    backgroundColor:
                                        controller.filter.value == "Advance"
                                            ? AppColors.secondaryThem
                                            : AppColors.primary,
                                    textStyle: TextStyle(
                                        color:
                                            controller.filter.value == "Advance"
                                                ? AppColors.white
                                                : AppColors.secondary)),
                                SizedBox(
                                  width: 10.w,
                                ),
                                FilterButton(
                                    text: "Credit Price",
                                    onTap: () {
                                      controller.selectFilter("Credit");
                                    },
                                    backgroundColor:
                                        controller.filter.value == "Credit"
                                            ? AppColors.secondaryThem
                                            : AppColors.primary,
                                    textStyle: TextStyle(
                                        color:
                                            controller.filter.value == "Credit"
                                                ? AppColors.white
                                                : AppColors.secondary)),
                                SizedBox(
                                  width: 10.w,
                                ),
                                // FilterButton(
                                //     text: "Aashiyana Price",
                                //     onTap: () {
                                //       controller.slecteFilter("Aashiyana");
                                //     },
                                //     backgroundColor: controller.filter.value == "Aashiyana"
                                //         ? AppColors.secondaryThem
                                //         : AppColors.primary,
                                //     textStyle: TextStyle(
                                //         color: controller.filter.value == "Aashiyana"
                                //             ? AppColors.white
                                //             : AppColors.secondary)),
                              ],
                            ),
                          )
                        : SizedBox.shrink();
                  }),
                  gap2,
                  SizedBox(
                    height: 5.h,
                  ),
                  Obx(() {
                    return controller.isLoading.value
                        ? Center(
                            child: SpinKitDoubleBounce(
                            color: AppColors.secondaryThem,
                          ))
                        : controller.filterList.value.isEmpty
                            ? Center(
                                child: AppTexts.fw4fz4("No results found."),
                              )
                            : ReusableListViewBuilder(
                                itemList: controller.filterList.value,
                                itemBuilder: (context, index) {
                                  final outstangingpaymentlist =
                                      controller.filterList[index];
                                  return PaymenthistoryListTile(
                                    model: outstangingpaymentlist,
                                    onTap: () {
                                      Get.toNamed(
                                          PaymentHistoryDetailedViewScreen
                                              .routeName,
                                          arguments: {
                                            "order_id": outstangingpaymentlist
                                                .orderId
                                                .toString(),
                                            "product_id": controller
                                                .selectedProduct.value.productId
                                                .toString()
                                          });
                                    },
                                  );
                                });
                  }),
                ],
              ),
            )))
          ],
        ),
      ),
    );
  }
}
