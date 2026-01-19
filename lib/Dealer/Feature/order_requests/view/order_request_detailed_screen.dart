import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/utils/product_type_section.dart';
import 'package:prabhusteels/core/utils/total_sum_sec.dart';
import 'package:prabhusteels/core/widgets/accept_common_popup.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/Dealer/feature/order_requests/controller/dealer_order_request_detailed_view.dart';

class DealerappOrderRequestDetailedViewScreen extends StatelessWidget {
  DealerappOrderRequestDetailedViewScreen({super.key});

  static const routeName = "/dealerappOrderRequestDetailedViewScreen";
  final DealersOrderRequestDetailedScreenController controller = Get.find();
  bool hasText(String? value) {
    return value != null && value.trim().isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔹 AppBar
            Obx(() {
              final id = controller.viewDealerOrderRequest.value.id;
              return CusttomCommonAppBAr(
                appBArName: "OD00${id ?? "Unknown"}",
              );
            }),

            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight,
                  ),
                  child: Obx(() {
                    final order = controller.viewDealerOrderRequest.value;
                    final customer = order.customerDetails;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppTexts.semiboldMediumHeading("Order Details"),
                        gap2,

                        /// 🔹 Order Placed Section
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            if (hasText(order.orderPlacedBy?.name))
                              rowTextsCommon(
                                "Order Placed by",
                                order.orderPlacedBy!.name!,
                              ),
                            if (hasText(order.orderPlacedBy?.designation))
                              rowTextsCommon(
                                "Designation",
                                order.orderPlacedBy!.designation!,
                              ),
                            if (hasText(order.orderDate))
                              rowTextsCommon(
                                "Order Date",
                                order.orderDate!,
                              ),
                          ],
                        ),

                        gap2,

                        /// 🔹 Customer & Order Info
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            if (hasText(order.orderType))
                              rowTextsCommon("Order Type", order.orderType!),
                            if (hasText(customer?.customerType))
                              rowTextsCommon(
                                  "Customer Type", customer!.customerType!),
                            if (hasText(customer?.customerName))
                              rowTextsCommon(
                                  "Customer Name", customer!.customerName!),
                            if (hasText(customer?.phone))
                              rowTextsCommon("Phone", customer!.phone!),
                            if (hasText(customer?.address)) ...[
                              AppTexts.fw4fz4("Address",
                                  fontSize: 12.sp,
                                  color: AppColors.secondary.withOpacity(.7)),
                              SizedBox(height: 10.h),
                              AppTexts.fw4fz4(customer!.address!,
                                  fontSize: 12.sp),
                              gap2,
                            ],
                            if (hasText(customer?.constructionType))
                              rowTextsCommon("Construction Type",
                                  customer!.constructionType!),
                            if (hasText(customer?.stageOfConstruction))
                              rowTextsCommon(
                                "Stage of construction",
                                customer!.stageOfConstruction!,
                                padding: EdgeInsets.zero,
                              ),
                          ],
                        ),

                        gap2,

                        /// 🔹 Payment Section
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            if (hasText(order.paymentTerms))
                              rowTextsCommon(
                                  "Payment Type", order.paymentTerms!),
                            if (hasText(order.billingDate))
                              rowTextsCommon(
                                "Billing Date",
                                order.billingDate!,
                                padding: EdgeInsets.zero,
                              ),
                          ],
                        ),

                        gap2,
                        AppTexts.semiboldMediumHeading(
                            "Product Type and Quantity"),
                        gap2,

                        /// 🔹 Product Items
                        if (order.orderItems != null &&
                            order.orderItems!.isNotEmpty)
                          ...order.orderItems!.map((orderItem) {
                            final details = orderItem.productDetails ?? [];

                            return Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Column(
                                children: [
                                  CommonCurvedContentContainer(
                                    backgroundColor: AppColors.primary,
                                    children: [
                                      if (hasText(orderItem.productName))
                                        rowTextsCommon(
                                          "Product Name",
                                          toFirstLetterTitleCase(
                                              orderItem.productName!),
                                          padding: EdgeInsets.zero,
                                        ),
                                    ],
                                  ),

                                  gap2,

                                  /// 🔹 Durashine / Structura
                                  if (ProductUtils.isDurashineOrStructura(
                                      orderItem.productCode ?? "")) ...[
                                    ...details.map((detail) {
                                      return Column(
                                        children: [
                                          DurashineProductDetailCard(
                                            productType:
                                                detail.productType ?? "",
                                            pieces: detail.pieces ?? 0,
                                            tonnage: detail.tonnage ?? 0,
                                            price: detail.rate ?? 0,
                                            rupee: rupee,
                                            productCode:
                                                orderItem.productCode ?? "",
                                          ),
                                          gap2,
                                        ],
                                      );
                                    })
                                  ] else ...[
                                    /// 🔹 Tata / Wiron
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        children: [
                                          rowthreeline(
                                              "Type", "Quantity", "Price"),
                                          ...details.map((detail) {
                                            return TataTisconProductDetailCard(
                                              typeName:
                                                  detail.productType ?? "",
                                              quantity:
                                                  "${detail.quantity ?? 0}",
                                              rate:
                                                  "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(detail.rate?.toStringAsFixed(2) ?? "0.00")}",
                                            );
                                          }),
                                        ],
                                      ),
                                    ),
                                  ],

                                  /// 🔹 Summary Section
                                  // if (ProductUtils.isTataTisconOrWiron(
                                  //     orderItem.productCode ?? ""))
                                  //   if (ProductUtils.isTataTisconOrWiron(
                                  //       orderItem.productCode ?? ""))
                                  //     ProductSummaryPreview(
                                  //       productName: orderItem.productName ??
                                  //           "Tata Tiscon",
                                  //       totalQuantity: orderItem.totalQuantity
                                  //               ?.toDouble() ??
                                  //           0.0,
                                  //       totalTonnage:
                                  //           orderItem.totalTon?.toDouble() ??
                                  //               0.0,
                                  //       totalAmount:
                                  //           order.totalAmount?.toDouble() ??
                                  //               0.0,
                                  //     )
                                  //   else
                                  //     CommonCurvedContentContainer(
                                  //       backgroundColor: AppColors.primary,
                                  //       children: [
                                  //         if (orderItem.totalQuantity != null)
                                  //           rowTextsCommon(
                                  //             "Total Quantity",
                                  //             "${orderItem.totalQuantity} Ton",
                                  //           ),
                                  //         rowTextsCommon(
                                  //           "Total Amount",
                                  //           "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(order.totalAmount?.toString() ?? "0.00")}",
                                  //           padding: EdgeInsets.zero,
                                  //         ),
                                  //       ],
                                  //     ),
                                ],
                              ),
                            );
                          }),

                        gap2,
                        AppTexts.Subheading("Additional Information"),
                        gap2,

                        if (hasText(order.additionalInformation))
                          AppTexts.fw4fz4(order.additionalInformation!),

                        gap2,

                        /// 🔹 Action Buttons
                        if (order.status == "Pending")
                          Row(
                            children: [
                              Expanded(
                                child: AppButton(
                                  text: "Reject",
                                  backgroundColor: AppColors.primary,
                                  textStyle: AppTextStyles.appButton.copyWith(
                                    color: AppColors.secondary,
                                  ),
                                  onPressed: () {
                                    Reject_popupCommon(onTap: (va) {
                                      controller.updateOrderStatus("Rejected",
                                          reason: va);
                                    });
                                  },
                                ),
                              ),
                              SizedBox(width: 16.w),
                              Expanded(
                                child: AppButton(
                                  text: "Accept",
                                  backgroundColor: AppColors.secondaryThem,
                                  onPressed: () {
                                    Accept_popupCommon(onTap: () {
                                      controller.updateOrderStatus("Accepted");
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                      ],
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
