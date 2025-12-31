import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Dealer/feature/all_order/view/dealer_all_order_list_tile.dart';
import 'package:prabhusteels/Dealer/feature/all_order/controller/all_order_controller.dart';
import 'package:prabhusteels/Dealer/feature/all_order/view/dealer_all_order_detailedscreen.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';

class dealerallorderListScreen extends StatelessWidget {
  dealerallorderListScreen({super.key});
  DealerAllOrderListController controller = Get.find();
  static const routeName = "/dealerallorderListScreen";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(appBArName: "All order"),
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
                      ),
                      gap2,
                  Obx(() {
                    return controller.dealerAllOrderList.value.isEmpty
                        ? Center(
                            child: AppTexts.fw4fz4("No results found."),
                          )
                        : ReusableListViewBuilder(
                            itemList: controller.dealerAllOrderList,
                            itemBuilder: (context, index) {
                              final dealerappallorderlist =
                                  controller.dealerAllOrderList[index];
                              return DealerAllorderListScreen(
                                model: dealerappallorderlist,
                                onTap: () {
                                  Get.toNamed(
                                      DealerallorderDetailedViewScreen
                                          .routeName,
                                      arguments: {
                                        "order_id":
                                            dealerappallorderlist.id.toString()
                                      });
                                },
                                status: controller
                                        .dealerAllOrderList[index].status ??
                                    "",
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
