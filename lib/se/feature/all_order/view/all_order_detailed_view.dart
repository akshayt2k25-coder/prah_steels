import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:order_tracker/order_tracker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/Core/utils/app_formatter.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/utils/product_type_section.dart';
import 'package:prabhusteels/core/utils/total_sum_sec.dart';
import 'package:prabhusteels/core/widgets/status_card.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/order_tracking_widget.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/Se/feature/create_order/view/create_order_screen.dart';
import 'package:prabhusteels/Se/feature/activity/widget/attachment_view_widget.dart';
import 'package:prabhusteels/Aso/features/outstanding_payment/widget/custom_arrow_button.dart';
import 'package:prabhusteels/Se/feature/all_order/controller/all_order_view_controller.dart';


class AllOrdersDetailedViewScreen extends StatelessWidget {
  AllOrdersDetailedViewScreen({super.key});
  static const routeName = "/allOrdersDetailedViewScreen";
  final AllorderViewController controller = Get.find();


  Widget showIfValid(String? value, Widget child) {
    if (value == null ||
        value.isEmpty ||
        value == "No Data" ||
        value == "Nill") {
      return SizedBox.shrink();
    }
    return child;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Obx(() {
              final id = controller.vieworder.value.id ?? "";
              return CusttomCommonAppBAr(appBArName: "OD00$id");
            }),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight,
                  ),
                  child: Obx(() {
                    final order = controller.vieworder.value;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (controller.isDirect.value) ...[
                          AppTexts.fw4fz4(
                              "Your order's dealer approval status is below."),
                          gap2,
                          StatusCard(
                            clr: order.status == "Pending"
                                ? AppColors.orange
                                : order.status == "Accounts Rejected"
                                    ? AppColors.red
                                    : AppColors.green,
                            status: order.status ?? "Pending",
                          ),
                          gap1,
                          if (order.status == "Accounts Rejected") ...[
                            AppTexts.fw4fz4("Reason for Rejection :"),
                            gap1,
                            AppTexts.fw4fz4(order.reaonForRejection ?? ""),
                            gap2,
                            AppTexts.fw4fz4(
                                "You can reassign this order to another dealer."),
                            gap2,
                            CustomArrowTextbutton(
                              buttonName: "Re-assign Dealer",
                              onTap: () {
                                Get.toNamed(SeCreateOrderScreen.routeName);
                              },
                            ),
                            gap2,
                          ],
                          Divider(color: AppColors.black),
                          if (Variables.chooseType != "SE" &&
                              order.status == "Accepted")
                            // OrderTracker(
                            //   status: [
                            //     Status(
                            //       title: "Pending",
                            //       date: order.acceptedTime ?? "",
                            //     ),
                            //     Status(
                            //       title: "Dispatched",
                            //       date: order.deliveredTime ?? "",
                            //     ),
                            //     Status(
                            //       title: "In Transit",
                            //       date: order.intransiteTime ?? "",
                            //     ),
                            //     Status(
                            //       title: "Delivered",
                            //       date: order.deliveredTime ?? "",
                            //     ),
                            //   ],
                            // ),
                          OrderTrackingWidget(trackerData: [
                            TrackerData(
                                title: "Pending",
                                date: order.acceptedTime ?? ""),
                            TrackerData(
                                title: "Dispatched",
                                date: order.deliveredTime ?? ""),
                            TrackerData(
                                title: "In Transit",
                                date: order.intransiteTime ?? ""),
                            TrackerData(
                                title: "Delivered",
                                date: order.deliveredTime ?? ""),
                          ]),
                        ],
                        gap1,
                        AppTexts.fw4fz4("Your order details are shown below."),
                        gap2,
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            showIfValid(
                              order.orderType?.name,
                              rowTextsCommon(
                                "Order Type",
                                order.orderType?.name ?? "",
                                rightTextStyle: GoogleFonts.poppins(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.secondary,
                                ),
                                padding: order.customerTypeId == null ||
                                        order.leadId == null
                                    ? EdgeInsets.zero
                                    : null,
                              ),
                            ),
                            if (order.customerTypeId != null &&
                                order.leadId != null) ...[
                              showIfValid(
                                  order.lead?.customerType?.name,
                                  rowTextsCommon(
                                    "Customer Type",
                                    order.lead?.customerType?.name ?? "",
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.secondary,
                                    ),
                                  )),
                              showIfValid(
                                  order.lead?.customerName,
                                  rowTextsCommon(
                                    "Customer Name",
                                    order.lead?.customerName ?? "",
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.secondary,
                                    ),
                                  )),
                              showIfValid(
                                  order.lead?.phone,
                                  rowTextsCommon(
                                    "Phone",
                                    order.lead?.phone ?? "",
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.secondary,
                                    ),
                                  )),
                              showIfValid(
                                  order.lead?.address,
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      AppTexts.fw4fz4("Address",
                                          fontSize: 12.sp,
                                          color: AppColors.secondary
                                              .withOpacity(.7)),
                                      gap1,
                                      AppTexts.fw4fz4(order.lead?.address ?? "",
                                          color: AppColors.secondary,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12.sp),
                                    ],
                                  )),
                            ],
                          ],
                        ),
                        gap2,
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            showIfValid(
                                order.dealer?.dealerCode,
                                rowTextsCommon(
                                  "Dealer Code",
                                  order.dealer?.dealerCode ?? "",
                                  rightTextStyle: GoogleFonts.poppins(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.secondary,
                                  ),
                                )),
                            showIfValid(
                                order.dealer?.dealerName,
                                rowTextsCommon("Dealer Name",
                                    order.dealer?.dealerName ?? "",
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.secondary,
                                    ),
                                    padding: EdgeInsets.zero)),
                          ],
                        ),
                        gap2,
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            showIfValid(
                                order.paymentTerm?.name,
                                rowTextsCommon(
                                  "Payment Type",
                                  order.paymentTerm?.name ?? "",
                                  rightTextStyle: GoogleFonts.poppins(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.secondary,
                                  ),
                                )),
                            if (order.paymentTerm?.name != "Credit") ...[
                              AttachmentViewWidget(
                                  imageList: order.attachment ?? []),
                            ],
                            if (order.paymentTerm?.name == "Credit")
                              rowTextsCommon(
                                "Credit Days",
                                order.creditdays.toString(),
                                rightTextStyle: GoogleFonts.poppins(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.secondary,
                                ),
                              ),
                            if (Variables.chooseType != "SE")
                              rowTextsCommon(
                                "Delivery Date",
                                "${order.deliveryDate}",
                                rightTextStyle: GoogleFonts.poppins(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.secondary,
                                ),
                              ),
                            rowTextsCommon(
                                "Billing Date", "${order.billingDate}",
                                rightTextStyle: GoogleFonts.poppins(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.secondary,
                                ),
                                padding: EdgeInsets.zero),
                          ],
                        ),
                        gap2,
                        AppTexts.Subheading("Product Type and Quantity"),
                        gap2,
                        if (order.orderItems != null &&
                            order.orderItems!.isNotEmpty)
                          ...order.orderItems!.map((orderItem) {
                            return Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Column(
                                children: [
                                  CommonCurvedContentContainer(
                                    backgroundColor: AppColors.primary,
                                    children: [
                                      rowTextsCommon(
                                          "Product Name",
                                          toFirstLetterTitleCase(
                                              orderItem.productName ?? ""),
                                          rightTextStyle: GoogleFonts.poppins(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.secondary),
                                          padding: EdgeInsets.zero),
                                    ],
                                  ),
                                  gap2,
                                  if (ProductUtils.isDurashineOrStructura(
                                      orderItem.productCode ?? "")) ...[
                                    ...orderItem.productDetails!.map((detail) {
                                      return Column(
                                        children: [
                                          DurashineProductDetailCard(
                                            productType: detail.typeName ?? "",
                                            pieces: detail.pieces ?? 0,
                                            productCode:
                                                orderItem.productCode ?? "",
                                            tonnage: detail.tonnage ?? 0,
                                            price: detail.rate ?? 0,
                                            rupee: rupee,
                                          ),
                                          gap2,
                                        ],
                                      );
                                    })
                                  ] else ...[
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        children: [
                                          rowthreeline(
                                              "Type", "Quantity", "Price"),
                                          if (orderItem.productDetails !=
                                                  null &&
                                              orderItem
                                                  .productDetails!.isNotEmpty)
                                            ...orderItem.productDetails!
                                                .map((detail) {
                                              return TataTisconProductDetailCard(
                                                typeName: detail.typeName ?? "",
                                                quantity:
                                                    "${detail.quantity ?? 0}",
                                                rate:
                                                    " ${AppFormatter.formatNumberFromStringtoDoblewithComas(detail.rate?.toString() ?? "0.00")}",
                                              );
                                            }),
                                        ],
                                      ),
                                    ),
                                  ],
                                  if (ProductUtils.isTataTisconOrWiron(
                                      orderItem.productCode ?? ""))
                                    ProductSummaryPreview(
                                      productName: orderItem.productCode,
                                      totalQuantity: order
                                              .orderItems![0].totalQuantity
                                              ?.toDouble() ??
                                          0,
                                      scheme: order.scheme,
                                      totalAmount:
                                          order.totalAmount?.toDouble() ?? 0,
                                    )
                                  else
                                    Column(
                                      children: [
                                        ProductSummaryPreview(
                                          productName: order
                                                      .orderItems?.isNotEmpty ==
                                                  true
                                              ? order.orderItems![0].productName
                                              : "",
                                          totalPieces:
                                              order.orderItems?.isNotEmpty ==
                                                      true
                                                  ? order.orderItems![0]
                                                      .totalQuantity
                                                  : 0,
                                          totalTonnage: order
                                                      .orderItems?.isNotEmpty ==
                                                  true
                                              ? order.orderItems![0].totalTon
                                              : 0,
                                          totalAmount: double.tryParse(order
                                                      .totalAmount
                                                      ?.toString() ??
                                                  "0") ??
                                              0,
                                          scheme: order.scheme?.toString(),
                                          showScheme: Variables.chooseType !=
                                                  "SE" &&
                                              Variables.chooseType != "Dealer",
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                            );
                          }),
                        gap2,
                        if (Variables.chooseType != "SE" &&
                            order.vehicleCategoryName != "No Data") ...[
                          CommonCurvedContentContainer(
                            backgroundColor: AppColors.primary,
                            children: [
                              showIfValid(
                                  order.vehicleCategoryName,
                                  rowTextsCommon("Vehicle Category",
                                      order.vehicleCategoryName ?? "",
                                      rightTextStyle: GoogleFonts.poppins(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.secondary,
                                      ),
                                      padding:
                                          order.vehicleCategoryId.toString() ==
                                                  "1"
                                              ? null
                                              : EdgeInsets.zero)),
                              showIfValid(
                                  order.vehicleNumber,
                                  rowTextsCommon(
                                    "Vehicle Number",
                                    order.vehicleNumber ?? "",
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.secondary,
                                    ),
                                  )),
                              showIfValid(
                                  order.driverName,
                                  rowTextsCommon(
                                    "Driver Name",
                                    order.driverName ?? "",
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.secondary,
                                    ),
                                  )),
                              showIfValid(
                                  order.vehicleNumber,
                                  rowTextsCommon(
                                      "Phone", order.vehicleNumber ?? "",
                                      rightTextStyle: GoogleFonts.poppins(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.secondary,
                                      ),
                                      padding: EdgeInsets.zero)),
                            ],
                          ),
                        ],
                        gap2,
                        showIfValid(
                            order.additionalInformation,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppTexts.Subheading("Additional Information"),
                                gap2,
                                AppTexts.Subtext("Instructions"),
                                gap2,
                                AppTexts.Subtext(
                                    order.additionalInformation ?? ""),
                                gap2,
                              ],
                            )),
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
