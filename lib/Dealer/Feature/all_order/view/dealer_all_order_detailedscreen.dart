import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/utils/total_sum_sec.dart';
import 'package:prabhusteels/core/widgets/status_card.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/core/widgets/order_tracking_widget.dart';
import 'package:prabhusteels/Dealer/feature/all_order/controller/all_order_detailed_controller.dart';

class DealerallorderDetailedViewScreen extends StatelessWidget {
  DealerallorderDetailedViewScreen({super.key});
  static const routeName = "/dealerallorderDetailedViewScreen";
  final DealerAllOrderViewController controller = Get.find();

  String displayValue(String? value, {String fallback = "Nill"}) {
    if (value == null ||
        value.trim().isEmpty ||
        value == "No Data" ||
        value == "No Data") {
      return fallback;
    }
    return value;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() {
              final orderId =
                  controller.dealerViewOrder.value.id?.toString() ?? "Unknown";
              return CusttomCommonAppBAr(appBArName: "OD00$orderId");
            }),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight,
                  ),
                  child: Obx(() {
                    final order = controller.dealerViewOrder.value;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppTexts.fw4fz4(
                            "Your order's dealer approval status is below."),
                        gap2,
                        StatusCard(
                          clr: (order.status == "Accounts Accepted" ||
                                  order.status == "Accepted")
                              ? AppColors.green
                              : (order.status == "Accounts Rejected" ||
                                      order.status == "Rejected")
                                  ? AppColors.red
                                  : AppColors.orange,
                          status:
                              displayValue(order.status, fallback: "Pending"),
                        ),
                        gap1,
                        if (order.status == "Accepted") ...[
                          gap2,
                          OrderTrackingWidget(
                            trackerData: [
                              TrackerData(
                                  title: "Pending",
                                  date: order.trackOrder?.acceptedTime ?? ""),
                              TrackerData(
                                  title: "Dispatched",
                                  date: order.trackOrder?.dispatchedTime ?? ""),
                              TrackerData(
                                  title: "In Transit",
                                  date: order.trackOrder?.intransitTime ?? ""),
                              TrackerData(
                                  title: "Delivered",
                                  date: order.trackOrder?.deliveredTime ?? ""),
                            ],
                          ),
                          gap2,
                        ],
                        AppTexts.fw4fz4(
                            "Here are your order details. Shows items, price, and status. Track updates easily!"),
                        gap2,
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            rowTextsCommon(
                                "Order Type", displayValue(order.orderType)),
                            rowTextsCommon("Payment Type",
                                displayValue(order.paymentTerms?.name)),
                            rowTextsCommon("Billing Date",
                                displayValue(order.billingDate)),
                            rowTextsCommon("Delivery Date",
                                displayValue(order.deliveryDate),
                                 padding: EdgeInsets.zero,),
                          ],
                        ),
                        gap2,
                        AppTexts.Subheading("Product Type and Quantity"),
                        gap2,
                        if (order.orderItems.isNotEmpty)
                          ...order.orderItems.map((orderItem) {
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CommonCurvedContentContainer(
                                    backgroundColor: AppColors.primary,
                                    children: [
                                      rowTextsCommon(
                                          "Product Name",
                                          toFirstLetterTitleCase(
                                              orderItem.productName ?? ""),
                                          padding: EdgeInsets.zero),
                                    ],
                                  ),
                                  gap2,
                                  if (ProductUtils.isTataTisconOrWiron(
                                      orderItem?.productCode ?? "")) ...[
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        children: [
                                          if (orderItem.productDetails !=
                                                  null &&
                                              orderItem
                                                  .productDetails!.isNotEmpty)
                                            ...orderItem.productDetails!
                                                .map((detail) {
                                              return CommonCurvedContentContainer(
                                                backgroundColor:
                                                    AppColors.primary,
                                                children: [
                                                  rowTextsCommon(
                                                    "Product Type",
                                                    "${detail.productType}",
                                                  ),
                                                  rowTextsCommon(
                                                    "Pieces",
                                                    "${detail.pieces}",
                                                  ),
                                                  rowTextsCommon(
                                                    "Tonnage",
                                                    "${detail.tonnage}",
                                                  ),
                                                  rowTextsCommon(
                                                    "Price",
                                                    "${detail.rate}",
                                                    padding: EdgeInsets.zero,
                                                  ),
                                                ],
                                              );
                                            })
                                        ],
                                      ),
                                    ),
                                  ] else ...[
                                    rowthreeline("Type", "Quantity", "Price"),
                                    if (orderItem.productDetails != null &&
                                        orderItem.productDetails!.isNotEmpty)
                                      ...orderItem.productDetails!
                                          .map((detail) {
                                        return rowthreeline(
                                          detail.productType ?? "",
                                          "${detail.quantity ?? 0} Ton",
                                          "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(detail.rate?.toString() ?? "0.00")}",
                                          leftTextStyle: GoogleFonts.poppins(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.secondary),
                                          centerTextStyle: GoogleFonts.poppins(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.secondary),
                                          rightTextStyle: GoogleFonts.poppins(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.secondaryThem),
                                          padding:
                                              EdgeInsets.only(bottom: 20.h),
                                        );
                                      }),
                                    if (ProductUtils.isTataTisconOrWiron(
                                        orderItem?.productCode ?? ""))
                                      ProductSummaryPreview(
                                        productName: "tata tiscon",
                                        totalQuantity: order
                                                .orderItems![0].totalQuantity
                                                ?.toDouble() ??
                                            0,
                                        totalTonnage: order
                                                .orderItems![0].totalTon
                                                ?.toDouble() ??
                                            0,
                                        totalAmount:
                                            order.totalAmount?.toDouble() ?? 0,
                                      )
                                    else
                                      CommonCurvedContentContainer(
                                        backgroundColor: AppColors.primary,
                                        children: [
                                          rowTextsCommon(
                                            "Total Quantity",
                                            order.orderItems != null &&
                                                    order.orderItems!.isNotEmpty
                                                ? "${order.orderItems![0].totalQuantity} Ton"
                                                : "",
                                          ),
                                          rowTextsCommon(
                                            "Total Amount",
                                            "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas(order.totalAmount?.toString() ?? "0.00")}",
                                            rightTextStyle: GoogleFonts.poppins(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w400,
                                                color: AppColors.secondaryThem),
                                            padding: EdgeInsets.zero,
                                          ),
                                        ],
                                      ),
                                  ],
                                ],
                              ),
                            );
                          }),
                        gap2,
                        AppTexts.fw4fz4(
                            "Here are the details of your selected vehicle."),
                        gap2,
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            rowTextsCommon(
                              "Vehicle Category",
                              displayValue(order.vehicle?.categoryName,
                                  fallback: ""),
                              padding:
                                  order.vehicle?.categoryId?.toString() == "1"
                                      ? null
                                      : EdgeInsets.zero,
                            ),
                            if (order.vehicle?.vehicleNumber?.isNotEmpty ==
                                true)
                              rowTextsCommon("Vehicle Number",
                                  displayValue(order.vehicle?.vehicleNumber)),
                            if (order.vehicle?.driverName?.isNotEmpty == true)
                              rowTextsCommon("Driver Name",
                                  displayValue(order.vehicle?.driverName)),
                            if (order.vehicle?.driverPhone?.isNotEmpty == true)
                              rowTextsCommon("Phone",
                                  displayValue(order.vehicle?.driverPhone)),
                          ],
                        ),
                        gap2,
                        AppTexts.Subheading("Additional Information"),
                        gap2,
                        AppTexts.Subtext("Instructions"),
                        gap2,
                        AppTexts.Subtext(displayValue(
                            order.additionalInformation,
                            fallback: "No instructions")),
                        gap2,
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
