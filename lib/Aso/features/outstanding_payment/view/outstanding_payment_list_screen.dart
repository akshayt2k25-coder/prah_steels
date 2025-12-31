import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/customTextField.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/view/outstanding_payment_list_tile.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/view/outstanding_payment_dealer_list_screen.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/controller/outstanding_payment_controller.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';

class OutstandingPaymentScreen extends StatelessWidget {
  OutstandingPaymentScreen({super.key});
  static const routeName = "/outstandingPaymentScreen";
  final OutstandingpaymentController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            const CusttomCommonAppBAr(
              appBArName: "Outstanding Payments",
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: AppSpacings.marginHeight,
                    horizontal: AppSpacings.marginWidth,
                  ),
                  child: Column(
                    children: [
                      textField(
                        hintText: "Search by Dealer name...",
                        onChanged: controller.onSearchChanged,
                      ),
                      gap2,
                      SizedBox(
                        height: 40,
                        child: Obx(() {
                          return ListView.separated(
                            scrollDirection: Axis.horizontal,
                            separatorBuilder: (_, __) =>
                                const SizedBox(width: 10),
                            itemCount: controller.productsList.length,
                            itemBuilder: (_, index) {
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
                        if (controller.isLoading.value) {
                          return const Padding(
                            padding: EdgeInsets.all(20),
                            child: CircularProgressIndicator(),
                          );
                        }

                        if (controller.outstandingpaymentList.isEmpty) {
                          return AppTexts.fw4fz4("No results found.");
                        }

                        return ReusableListViewBuilder(
                          itemList: controller.outstandingpaymentList,
                          itemBuilder: (_, index) {
                            final item =
                                controller.outstandingpaymentList[index];
                            return OutstandingPaymentListScreen(
                              model: item,
                              onTap: () {
                                Get.toNamed(
                                  OutstandingPaymentDealerScreen.routeName,
                                  arguments: {
                                    "dealer_id": item.dealerId.toString(),
                                    "dealer_code": item.dealerCode.toString(),
                                    "product_id": controller
                                        .selectedProduct.value.productId
                                        .toString()
                                  },
                                );
                              },
                            );
                          },
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
