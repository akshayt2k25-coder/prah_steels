import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/app_texts.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/Se/feature/create_lead/controller/create_lead_controller.dart';

class PreviewLeadScreemn extends StatelessWidget {
  PreviewLeadScreemn({super.key});
  static const routeName = "/previewLead";
  late final _controller = Get.find<CreateLeadController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            const CusttomCommonAppBAr(appBArName: "Preview Lead"),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: AppSpacings.marginWidth,
                      vertical: AppSpacings.marginHeight),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          greyContentText(
                              "Review the new customer details you entered."),
                        ],
                      ),
                      gap2,
                      rowTextsCommon(
                          padding: EdgeInsets.only(bottom: 10.h),
                          "Status",
                          "First Meet Date"),
                      rowTextsCommon(
                        "Open",
                        DateFormat('dd/MM/yyyy').format(DateTime.now()),
                        leftTextStyle: GoogleFonts.poppins(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.secondary.withOpacity(.7),
                        ),
                        rightTextStyle: GoogleFonts.poppins(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.secondary.withOpacity(.7),
                        ),
                      ),
                      CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                              "Type",
                              _controller
                                      .customerType.value?.customerTypeName ??
                                  "No Type"),
                          rowTextsCommon("Customer Name",
                              _controller.customerNameContoller.text ?? "Nil"),
                          AppTexts.fw4fz4("Address",
                              fontSize: 12.sp,
                              color: AppColors.secondary.withOpacity(.7)),
                          SizedBox(
                            height: 10.h,
                          ),
                          AppTexts.fw4fz4(
                            _controller.addressContoller.text ?? "Nil",
                            fontSize: 12.sp,
                          ),
                          gap2,
                          rowTextsCommon("City",
                              _controller.cityContoller.text ?? "No City"),
                          rowTextsCommon(
                              "Location",
                              _controller.locationContoller.text ??
                                  "No Location"),
                          rowTextsCommon(
                            "Phone",
                            _controller.phoneContoller.text ?? "No Phone",
                            padding: EdgeInsets.zero,
                          ),
                        ],
                      ),
                      gap2,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          greyContentText(
                            "Review the selected route and district.",
                          ),
                        ],
                      ),
                      gap2,
                      CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                              "District",
                              _controller.district.value?.districtName ??
                                  "No District"),
                          rowTextsCommon(
                            "Route",
                            _controller.route.value?.routeName ?? "No Route",
                            padding: EdgeInsets.zero,
                          ),
                        ],
                      ),
                      gap2,
                      Obx(
                        () {
                          return AppButton(
                            text: "Submit",
                            busy: _controller.isBusy.value,
                            backgroundColor: AppColors.secondaryThem,
                            onPressed: () {
                              _controller.createLead();
                              // _controller.clear();
                            },
                          );
                        }
                      )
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
