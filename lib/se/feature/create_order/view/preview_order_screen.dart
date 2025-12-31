import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/utils/common_function.dart';
import 'package:prabhusteels/core/utils/product_type_section.dart';
import 'package:prabhusteels/core/utils/total_sum_sec.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/Core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/Se/feature/activity/widget/attachment_view_widget.dart';
import 'package:prabhusteels/Se/feature/create_order/controller/preview_controller.dart';

class PreviewOrderScreen extends StatelessWidget {
  PreviewOrderScreen({super.key});
  static const routeName = "/preview";
  late final PreviewController _controller = Get.put(PreviewController());
  bool get _isDealerFlow => Variables.chooseType == "Dealer";
  bool get _isSEFlow => Variables.chooseType == "SE";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            const CusttomCommonAppBAr(appBArName: "Preview order"),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight,
                  ),
                  child: Obx(
                    () {
                      final createOrder = _controller.createOrderModel.value;
                      final orderItems = createOrder.orderItems ?? [];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (!_isDealerFlow) ...[
                            CommonCurvedContentContainer(
                              backgroundColor: AppColors.primary,
                              children: [
                                rowTextsCommon(
                                  "Order Type",
                                  _controller.orderType.value,
                                  rightTextStyle: GoogleFonts.poppins(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.secondary,
                                  ),
                                ),
                                rowTextsCommon(
                                  "Customer Type",
                                  _controller.customTypeName.value ?? "",
                                  rightTextStyle: GoogleFonts.poppins(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.secondary,
                                  ),
                                  padding: _controller.customTypeName.value ==
                                          "Dealer"
                                      ? EdgeInsets.zero
                                      : null,
                                ),
                                if (_controller.customTypeName.value !=
                                    "Dealer") ...[
                                  rowTextsCommon(
                                    "Customer Name",
                                    _controller.leadModel.value.customerName ??
                                        "",
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.secondary,
                                    ),
                                  ),
                                  rowTextsCommon(
                                    "Phone",
                                    _controller.leadModel.value.phone ?? "",
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.secondary,
                                    ),
                                  ),
                                  AppTexts.fw4fz4(
                                    "Address",
                                    fontSize: 12.sp,
                                    color: AppColors.secondary.withOpacity(.7),
                                  ),
                                  gap1,
                                  AppTexts.fw4fz4(
                                    _controller.leadModel.value.address ?? "",
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.secondary,
                                  ),
                                ],
                              ],
                            ),
                            gap2,
                            CommonCurvedContentContainer(
                              backgroundColor: AppColors.primary,
                              children: [
                                rowTextsCommon(
                                  "Dealer Code",
                                  _controller.delearModel.value.dealerCode ??
                                      "",
                                  rightTextStyle: GoogleFonts.poppins(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.secondary,
                                  ),
                                ),
                                rowTextsCommon(
                                  "Dealer Name",
                                  _controller.delearModel.value.dealerName ??
                                      "",
                                  rightTextStyle: GoogleFonts.poppins(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.secondary,
                                  ),
                                  padding: EdgeInsets.zero,
                                ),
                              ],
                            ),
                          ],
                          gap2,
                          CommonCurvedContentContainer(
                            backgroundColor: AppColors.primary,
                            children: [
                              if (_isDealerFlow)
                                rowTextsCommon(
                                  "Order Type",
                                  _controller.orderType.value,
                                  rightTextStyle: GoogleFonts.poppins(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.secondary,
                                  ),
                                ),
                              rowTextsCommon(
                                "Payment Type",
                                _controller.paymentType.value ?? "",
                                rightTextStyle: GoogleFonts.poppins(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.secondary,
                                ),
                              ),
                              Visibility(
                                visible:
                                    (_controller.paymentType.value ?? "") !=
                                        "Credit",
                                maintainSize: false,
                                maintainAnimation: false,
                                maintainState: false,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AttachmentViewWidget(
                                      imageList: createOrder.attachment ?? [],
                                    ),
                                  ],
                                ),
                              ),
                              if ((_controller.paymentType.value ?? "") ==
                                  "Credit") ...[
                                rowTextsCommon(
                                  "Credit Days",
                                  createOrder.creditdays ?? "",
                                  rightTextStyle: GoogleFonts.poppins(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.secondary,
                                  ),
                                ),
                              ],
                              if (!_isSEFlow)
                                rowTextsCommon(
                                  "Delivery Date",
                                  createOrder.deliveryDate ?? "",
                                  rightTextStyle: GoogleFonts.poppins(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.secondary,
                                  ),
                                ),
                              rowTextsCommon(
                                "Billing Date",
                                createOrder.billingDate ?? "",
                                rightTextStyle: GoogleFonts.poppins(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.secondary,
                                ),
                                padding: EdgeInsets.zero,
                              ),
                            ],
                          ),
                          gap2,
                          AppTexts.heading(
                            "Product Type and Quantity",
                            fontSize: 16.sp,
                          ),
                          gap2,
                          if (orderItems.isNotEmpty)
                            ...orderItems.map((orderItem) {
                              final details = orderItem.productDetails ?? [];
                              final isDurashine =
                                  (orderItem.name ?? "").toLowerCase() ==
                                          "durashine" ||
                                      (orderItem.name ?? "").toLowerCase() ==
                                          "structura";
                              return Column(
                                children: [
                                  CommonCurvedContentContainer(
                                    backgroundColor: AppColors.primary,
                                    children: [
                                      rowTextsCommon(
                                          "Product Name",
                                          toFirstLetterTitleCase(
                                              orderItem.name ?? ""),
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
                                    if (details.isNotEmpty)
                                      ...details.map((detail) {
                                        return 
                                            DurashineProductDetailCard(
                                              productType:
                                                  detail.typeName ?? "",
                                                  productCode:orderItem.productCode ?? "" ,
                                              pieces: detail.pieces ?? 0,
                                              tonnage: detail.tonnage ?? 0,
                                              price: detail.rate ?? 0,
                                              rupee: rupee,
                                            );
                                           
                                         
                                      }),
                                    if (details.isEmpty)
                                      AppTexts.fw4fz4(
                                        "No product details available",
                                        fontSize: 12.sp,
                                      ),
                                  ] else
                                    Padding(
                                      padding:
                                          const EdgeInsets.fromLTRB(8, 8, 8, 0),
                                      child: Column(
                                        children: [
                                          rowthreeline(
                                              "Type", "Quantity", "Price"),
                                          if (details.isNotEmpty)
                                            ...details.map((detail) {
                                              return TataTisconProductDetailCard(
                                                typeName: detail.typeName ?? "",
                                                quantity:
                                                    "${detail.quantity ?? 0}",
                                                rate:
                                                    "${AppFormatter.formatNumberFromStringtoDoblewithComas(detail.rate?.toString() ?? "0.00")}",
                                              );
                                            }),
                                          if (details.isEmpty)
                                            AppTexts.fw4fz4(
                                              "No product details available",
                                              fontSize: 12.sp,
                                            ),
                                        ],
                                      ),
                                    ),
                                  gap2,
                                  if (isDurashine)
                                    ProductSummaryPreview(
                                      productName: "durashine",
                                      totalPieces: double.tryParse(
                                            _controller.quantity.value ?? "0",
                                          ) ??
                                          0.0,
                                      scheme: createOrder.scheme,
                                      totalTonnage:
                                          (orderItem.totalTonnage ?? 0)
                                              .toDouble(),
                                      totalAmount:
                                          (createOrder.totalAmount ?? 0)
                                              .toDouble(),
                                    )
                                  else
                                    CommonCurvedContentContainer(
                                      backgroundColor: AppColors.primary,
                                      children: [
                                        rowTextsCommon(
                                          "Total Quantity",
                                          "${AppFormatter.formatNumberFromStringtoDoblewithComas(_controller.quantity.value ?? "0")} Ton",
                                        ),
                                        if (!_isSEFlow && !_isDealerFlow)
                                          rowTextsCommon(
                                            "Scheme",
                                            createOrder.scheme ?? "N/A",
                                          )
                                        else
                                          const SizedBox.shrink(),
                                        rowTextsCommon(
                                          "Total Amount",
                                          "$rupee ${AppFormatter.formatNumberFromStringtoDoblewithComas((createOrder.totalAmount ?? 0).toString())}",
                                          rightTextStyle: GoogleFonts.poppins(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.secondaryThem,
                                          ),
                                          padding: EdgeInsets.zero,
                                        ),
                                      ],
                                    ),
                                ],
                              );
                            })
                          else
                            AppTexts.fw4fz4(
                              "No products added to this order.",
                              fontSize: 12.sp,
                            ),
                          if (!_isSEFlow) ...[
                            gap2,
                            AppTexts.fw4fz4(
                              "Here are the details of your selected vehicle.",
                              fontSize: 12.sp,
                            ),
                            gap2,
                            CommonCurvedContentContainer(
                              backgroundColor: AppColors.primary,
                              children: [
                                rowTextsCommon(
                                  "Vehicle Category",
                                  _controller.vehicleTypeText,
                                  rightTextStyle: GoogleFonts.poppins(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.secondary,
                                  ),
                                  padding: _controller.hasExtraVehicleInfo
                                      ? null
                                      : EdgeInsets.zero,
                                ),
                                if (_controller.vehicleNumberText.isNotEmpty)
                                  rowTextsCommon(
                                    "Vehicle Number",
                                    _controller.vehicleNumberText,
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.secondary,
                                    ),
                                  ),
                                if (_controller.driverNameText.isNotEmpty)
                                  rowTextsCommon(
                                    "Driver Name",
                                    _controller.driverNameText,
                                    rightTextStyle: GoogleFonts.poppins(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.secondary,
                                    ),
                                  ),
                                if (_controller.driverPhoneText.isNotEmpty)
                                  rowTextsCommon(
                                      "Phone", _controller.driverPhoneText,
                                      rightTextStyle: GoogleFonts.poppins(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.secondary,
                                      ),
                                      padding: EdgeInsets.zero),
                              ],
                            ),
                          ],
                          gap2,
                          if ((createOrder.additionalInformation ?? "")
                              .trim()
                              .isNotEmpty) ...[
                            AppTexts.heading(
                              "Additional Information",
                              fontSize: 16.sp,
                            ),
                            gap2,
                            AppTexts.Subtext("Instructions"),
                            gap2,
                            AppTexts.fw4fz4(
                              createOrder.additionalInformation ?? "",
                              fontSize: 12.sp,
                            ),
                            gap2,
                          ],
                          Obx(
                            () {
                              return AppButton(
                                border: _controller.isBusy.value,
                                text: _controller.isBusy.value
                                    ? "Placing..."
                                    : "Place Order",
                                backgroundColor: AppColors.secondaryThem,
                                onPressed: _controller.isBusy.value
                                    ? null
                                    : _controller.createOrder,
                              );
                            },
                          ),
                          gap2,
                        ],
                      );
                    },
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

// String formatDate(String rawDate) {
//   try {
//     final inputFormat = DateFormat("dd-MM-yyyy");
//     final outputFormat = DateFormat("dd/MM/yyyy");
//     final date = inputFormat.parse(rawDate);
//     return outputFormat.format(date);
//   } catch (e) {
//     return rawDate;
//   }
// }
