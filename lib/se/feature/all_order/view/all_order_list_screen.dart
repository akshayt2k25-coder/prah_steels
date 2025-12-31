import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';
import 'package:prabhusteels/Se/feature/home/screens/home_screen.dart';
import 'package:prabhusteels/Se/feature/all_order/widget/custom_appBar.dart';
import 'package:prabhusteels/Se/feature/all_order/view/all_order_filter.dart';
import 'package:prabhusteels/Se/feature/all_order/view/all_order_list_tile.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Se/feature/all_order/view/all_order_detailed_view.dart';
import 'package:prabhusteels/Se/feature/all_order/controller/all_order_controller.dart';

class AllOdersListScreen extends StatelessWidget {
  AllOdersListScreen({super.key});
  static const routeName = "/allOdersListScreen";
  AllorderController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Obx(() {
              return CusttomCommonAppBAr(
                appBArName: "All Orders",
                leadingPress: () {
                  Get.toNamed(HomeScreen.routeName);
                },
                isTextField: controller.isSearch.value,
                trailingIcon: controller.isSearch.value ? null : Icons.tune,
                onChange: (String va) {
                  if (va.isNotEmpty) {
                    controller.onSearchChanged(va ?? "null");
                  } else {
                    controller.onSearchChanged("null");
                  }
                },
                trailingPress: controller.isSearch.value
                    ? null
                    : () {
                        AllorderbottomSheet(onTap: (va) {
                          controller.fetchAllOrders(
                              searchKey: va,
                              productId: controller
                                      .selectedProduct.value.productId
                                      .toString() ??
                                  "");
                        });
                      },
              );
            }),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacings.marginWidth,
                  vertical: AppSpacings.marginHeight,
                ),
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
                        return controller.isSearch.value
                            ? controller.orderSearchList.value.isEmpty
                                ? Center(
                                    child: AppTexts.fw4fz4("No results found."),
                                  )
                                : ReusableListViewBuilder(
                                    itemList: controller.orderSearchList.value,
                                    itemBuilder: (context, index) {
                                      final allorderlist =
                                          controller.orderSearchList[index];
                                      return ListAllOrdersCard(
                                        id: allorderlist.orderId.toString(),
                                        name: allorderlist.dealerName,
                                        date: AppFormatter.formatDate(
                                            allorderlist.createdAt.toString()),
                                        totalAmount:
                                            allorderlist.totalAmount.toString(),
                                        onTap: () {
                                          Get.toNamed(
                                              AllOrdersDetailedViewScreen
                                                  .routeName,
                                              arguments: {
                                                "order_id": allorderlist.orderId
                                                    .toString()
                                              });
                                        },
                                        status: allorderlist.status ?? "",
                                      );
                                    },
                                  )
                            : controller.isBusy.value
                                ? Center(
                                    child: SpinKitDoubleBounce(
                                    color: AppColors.secondaryThem,
                                  ))
                                : controller.orderList.value.isEmpty
                                    ? Center(
                                        child: AppTexts.fw4fz4(
                                            "No results found."),
                                      )
                                    : ReusableListViewBuilder(
                                        itemList: controller.orderList.value,
                                        itemBuilder: (context, index) {
                                          final allorderlist =
                                              controller.orderList[index];
                                          return ListAllOrdersCard(
                                            model: allorderlist,
                                            id: allorderlist.id.toString(),
                                            name: allorderlist.dealer?.name,
                                            date: AppFormatter.formatDateString(
                                                allorderlist.createdAt
                                                    .toString()),
                                            totalAmount: allorderlist
                                                .totalAmount
                                                .toStringAsFixed(2),
                                            onTap: () {
                                              Get.toNamed(
                                                  AllOrdersDetailedViewScreen
                                                      .routeName,
                                                  arguments: {
                                                    "order_id": allorderlist.id
                                                        .toString()
                                                  });
                                            },
                                            status: controller
                                                    .orderList[index].status ??
                                                "",
                                          );
                                        },
                                      );
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
