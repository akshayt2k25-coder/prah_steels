import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/customTextField.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/view/oustanding_payment_detailed_view.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/view/outstanding_payment_dealer_list_tile.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/controller/outstanding_payment_dealer_controller.dart';

class OutstandingPaymentDealerScreen extends StatelessWidget {
  OutstandingPaymentDealerScreen({super.key});
  OutstandingpaymentDealerController controller = Get.find();
  static const routeName = "/outstandingPaymentDealerScreen";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(
                appBArName: "${controller.dealercode.toString() ?? "Unknown"}"),
            Expanded(
                child: SingleChildScrollView(
                    child: Padding(
              padding: EdgeInsets.symmetric(
                  vertical: AppSpacings.marginHeight,
                  horizontal: AppSpacings.marginWidth),
              child: Column(
                children: [
                  textField(
                    hintText: "Search by invoice... ",
                    onChanged: (String seachkey) {
                      if (seachkey.isNotEmpty) {
                        controller.getoutstandingpaymentdealer(
                          controller.dealerid,
                          controller.productid,
                          seachkey ?? "null",
                        );
                      } else {
                        controller.getoutstandingpaymentdealer(
                            controller.dealerid, controller.productid, "");
                      }
                    },
                  ),
                  gap2,
                  Obx(() {
                    return controller.outstandingpaymentdealer.value.isEmpty
                        ? Center(
                            child: AppTexts.fw4fz4("No results found."),
                          )
                        : ReusableListViewBuilder(
                            itemList: controller.outstandingpaymentdealer,
                            itemBuilder: (context, index) {
                              final outstangingpaymentdealerlist =
                                  controller.outstandingpaymentdealer[index];
                              return OutstandingPaymentDealerListScreen(
                                model: outstangingpaymentdealerlist,
                                onTap: () {
                                  Get.toNamed(
                                      OutstandingPaymentDetailedViewScreen
                                          .routeName,
                                      arguments: {
                                        "order_id": outstangingpaymentdealerlist
                                            .orderId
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
