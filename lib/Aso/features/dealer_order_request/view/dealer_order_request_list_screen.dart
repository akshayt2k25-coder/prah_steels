import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';
import 'package:prabhusteels/core/widgets/no_data_found.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/view/dealer_order_request_list_tile.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/view/dealer_order_request_detailed_view.dart';
import 'package:prabhusteels/Aso/features/dealer_order_request/controller/dealer_order_request_controller.dart';

class OrderRequestListScreen extends StatelessWidget {
  OrderRequestListScreen({super.key});
  static const routeName = "/orderRequestListScreen";
  OrderRequestListController controller = Get.find();
  List<String> statusList = ["Pending", "Rejected", "Accepted"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Obx(() {
              return CusttomCommonAppBAr(
                appBArName: "Order Requests",
                isTextField: controller.isSearch.value,
                // trailingIcon: controller.isSearch.value ? null : Icons.tune,
                // trailingPress: () {
                //   OrderrequestbottomSheet();
                // },
              );
            }),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                          ? NoDataFound()
                          : ReusableListViewBuilder(
                              itemList: controller.orderList,
                              itemBuilder: (context, index) {
                                final allorderlist = controller.orderList[index];
                                return ListallOrderRequestManagemmentcard(
                                  model: allorderlist,
                                  onTap: () {
                                    Get.toNamed(
                                        DealerOrderRequestDetailedViewScreen
                                            .routeName,
                                        arguments: {
                                          "order_id": allorderlist.id.toString()
                                        })?.then((value){
                                          if(value){
                                            controller.getDealerOrderList(controller.selectedProduct.value.productId.toString());
                                          }
                            
                                        });
                                  },
                                  status: controller.orderList[index].status ?? "",
                                );
                              },
                            );
                    }),
                  ],
                ),
              ),
            ))
          ],
        ),
      ),
    );
  }
}


