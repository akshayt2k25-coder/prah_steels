import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/Core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Dealer/feature/outstanding_payment/view/outstanding_payment_list_screen.dart';
import 'package:prabhusteels/Dealer/feature/outstanding_payment/view/oustanding_payment_detailed_view.dart';
import 'package:prabhusteels/Dealer/feature/outstanding_payment/controller/dealer_outstanding_payment_controller.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';

class DealerOutstandingPaymentAsoMAinScreen extends StatelessWidget {
  DealerOutstandingPaymentAsoMAinScreen({super.key});
  DealerOutstandingpaymentController controller = Get.find();
  static const routeName = "/dealerOutstandingPaymentAsoMAinScreen";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(
              appBArName: "Outstanding Payments",
            ),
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
                        itemBuilder: (_, index) {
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
                    return controller.outstandingPaymentList.value.isEmpty
                        ? Center(
                            child: AppTexts.fw4fz4("No results found."),
                          )
                        : ReusableListViewBuilder(
                            itemList: controller.outstandingPaymentList,
                            itemBuilder: (context, index) {
                              final outstangingpaymentlist =
                                  controller.outstandingPaymentList[index];
                              return DealeroutstandingPaymentListScreen(
                                model: outstangingpaymentlist,
                                onTap: () {
                                  Get.toNamed(
                                      DealerOutstandingPaymentDetailedViewScreen
                                          .routeName,
                                      arguments: {
                                        "order_id":
                                            outstangingpaymentlist.id.toString()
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
