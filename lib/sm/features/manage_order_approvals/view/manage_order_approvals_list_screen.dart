import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';
import 'package:prabhusteels/Sm/features/manage_order_approvals/controller/manage_order_approvals_controller.dart';
import 'package:prabhusteels/Sm/features/manage_order_approvals/view/manage_order_approvals_list_tile.dart';
import 'package:prabhusteels/Sm/features/manage_order_approvals/view/manage_order_approvals_detailedview.dart';

class Manageorderapprovalscreen extends StatelessWidget {
  Manageorderapprovalscreen({super.key});

  static const routeName = "/manageorderapprovalscreen";
  final ManageOrderApprovalsController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(appBArName: "Manage Order Approvals"),
            Expanded(
              child: Stack(
                children: [
                  /// 🔄 Pull-to-refresh
                  RefreshIndicator(
                    onRefresh: controller.refreshOrders,
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: AppSpacings.marginHeight,
                          horizontal: AppSpacings.marginWidth,
                        ),
                        child: Column(
                          children: [
                            /// 🔘 Product Filter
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
                                      final isSelected = controller
                                              .selectedProduct
                                              .value
                                              .productId ==
                                          data.productId;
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
                              /// 👀 listen to product change
                              final _ = controller.selectedProduct.value;

                              if (controller.isLoading.value) {
                                return const SizedBox(); // loader handled separately
                              }

                              if (controller.orderApprovals.isEmpty) {
                                return Center(
                                  child: AppTexts.fw4fz4("No results found."),
                                );
                              }

                              return ReusableListViewBuilder(
                                itemList: controller.orderApprovals,
                                itemBuilder: (context, index) {
                                  final order =
                                      controller.orderApprovals[index];

                                  return ManageOrderApprovalsListScreen(
                                    model: order,
                                    status: order.orderStatus ?? "",
                                    onTap: () {
                                      Get.toNamed(
                                        ManageorderDetailedViewScreen.routeName,
                                        arguments: {
                                          "order_id": order.id.toString(),
                                        },
                                      )?.then((_) {
                                        /// 🔄 refresh for selected product
                                        controller.refreshOrders();
                                      });
                                    },
                                  );
                                },
                              );
                            }),

                            // Obx(() {
                            //   if (controller.orderApprovals.isEmpty) {
                            //     return Center(
                            //       child: AppTexts.fw4fz4("No results found."),
                            //     );
                            //   }
                            //   return ReusableListViewBuilder(
                            //     itemList: controller.orderApprovals,
                            //     itemBuilder: (context, index) {
                            //       final order =
                            //           controller.orderApprovals[index];
                            //       return ManageOrderApprovalsListScreen(
                            //         model: order,
                            //         status: order.orderStatus ?? "",
                            //         onTap: () {
                            //           Get.toNamed(
                            //             ManageorderDetailedViewScreen.routeName,
                            //             arguments: {
                            //               "order_id": order.id.toString(),
                            //             },
                            //           )?.then((_) {
                            //             controller.refreshOrders();
                            //           });
                            //         },
                            //       );
                            //     },
                            //   );
                            // }),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Obx(
                    () => controller.isLoading.value
                        ? Container(
                            color: Colors.white,
                            child: Center(
                              child: SpinKitDoubleBounce(
                                color: AppColors.secondaryThem,
                                size: 50,
                              ),
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
