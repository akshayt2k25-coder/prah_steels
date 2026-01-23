import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Dealer/feature/order_requests/view/order_request_tile.dart';
import 'package:prabhusteels/Dealer/feature/order_requests/view/order_request_detailed_screen.dart';
import 'package:prabhusteels/Dealer/feature/order_requests/controller/dealer_order_request_list_controller.dart';

class DealerappOrderRequestsScreen extends StatelessWidget {
  DealerappOrderRequestsScreen({super.key});
  DealerappOrderRequestListController controller = Get.find();
  static const routeName = "/dealerappOrderRequestsScreen";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(appBArName: "Order Request"),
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
                                onTap: () =>
                                    controller.selectProductType(data),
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
                    ),gap,
                  Obx(() {
                    return controller.orderList.value.isEmpty
                        ? Center(
                            child: AppTexts.fw4fz4("No results found."),
                          )
                        : ReusableListViewBuilder(
                            itemList: controller.orderList,
                            itemBuilder: (context, index) {
                              final outstangingpaymentlist =
                                  controller.orderList[index];
                              return DealerappOrderRequestListScreen(
                                model: outstangingpaymentlist,
                                onTap: () {
                                  Get.toNamed(
                                      DealerappOrderRequestDetailedViewScreen
                                          .routeName,
                                      arguments: {
                                        "order_id":
                                            outstangingpaymentlist.id.toString()
                                      });
                                },
                                status: outstangingpaymentlist.status ?? "",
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
