import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/custom_borderArrowText.dart';
import 'package:prabhusteels/Se/feature/profile/widget/date_widget.dart';
import 'package:prabhusteels/Se/feature/travel_claim/views/add_claim.dart';
import 'package:prabhusteels/Se/feature/travel_claim/views/dayend_sfgrid_view.dart';
import 'package:prabhusteels/Se/feature/travel_claim/controller/travel_claim_controller.dart';

class DayendExpense extends StatelessWidget {
  DayendExpense({super.key});
  static const routeName = "/travelClaimScreen";
  final TravelclaimController controller = Get.find<TravelclaimController>();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CusttomCommonAppBAr(appBArName: "Day End Expense"),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    BorderedTextArrowButton(
                      color: AppColors.primary,
                      heading: "Add Claim",
                      onTAp: () {
                        Get.toNamed(AdddayendScreen.routeName);
                      },
                    ),
                    gap2,
                    AppTexts.Subheading("Summary"),
                    gap1,
                    Row(
                      children: [
                        Expanded(
                          child: ActiveDateFormField(
                              format: DateFormat('dd/MM/yyyy'),
                              controller: controller.fromDateController,
                              label: "From Date ",
                              onSaved: (newValue) {
                                if (newValue != null) {
                                  controller.fromDateController.text =
                                      DateFormat('dd/MM/yyyy').format(newValue);
                                  controller
                                      .fetchTravelClaimGrid(); // ✅ API Call
                                }
                                // widget.promisedReceiptDate2.text=   DateFormat('dd-MM-yyyy').format(newValue!);
                              },
                              enable: true),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child: ActiveDateFormField(
                              format: DateFormat('dd/MM/yyyy'),
                              controller: controller.toDateController,
                              label: "To Date ",
                              onSaved: (newValue) {
                                if (newValue != null) {
                                  controller.toDateController.text =
                                      DateFormat('dd/MM/yyyy').format(newValue);
                                  controller
                                      .fetchTravelClaimGrid(); // ✅ API Call
                                }
                                // widget.promisedReceiptDate2.text=   DateFormat('dd-MM-yyyy').format(newValue!);
                              },
                              enable: true),
                        ),
                      ],
                    ),
                    gap2,
                    Container(
                      height: Get.height - 400.h,
                      width: Get.width,
                      child: Obx(() => controller.isLoadingDayend.value == true
                          ? Center(
                              child: CircularProgressIndicator(
                              strokeWidth: 0.7,
                              color: AppColors.primary,
                            ))
                          : DayendSummary_SfgridView().sfgrid_desktop()),
                    ),
                    gap2,
                    AppTexts.fw4fz4(
                      "Total Amount are shown below.",
                      color: AppColors.hintTextGrey,
                    ),
                    gap2,
                    Obx(() {
                      return rowTextsCommon(
                          "Total Amount :",
                          " $rupee ${controller.modeltravelclaim.value?.summary?.totalAmount.toString()}" ??
                              "0",
                          leftTextStyle: GoogleFonts.poppins(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.secondary,
                          ),
                          rightTextStyle: GoogleFonts.poppins(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.secondary,
                          ),
                          padding: EdgeInsets.zero);
                    }),
                    gap2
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
