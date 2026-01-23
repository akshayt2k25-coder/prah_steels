import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/core/widgets/custom_borderArrowText.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/basic_infomation.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/lost_lead_controller.dart';

class LostLeaddetailedPreviewScreen extends StatelessWidget {
  LostLeaddetailedPreviewScreen({super.key});
  static const routeName = "/lostDetailedPreviewScreen";
  late final _lostcontroller = Get.find<LeadLostController>();
  @override
  Widget build(BuildContext context) {
    final constructionTypeName =
        _lostcontroller.leadUpdate.value.constructiontypename;
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CusttomCommonAppBAr(appBArName: "Preview"),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Obx(() {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      rowTextsCommon(
                          padding: EdgeInsets.only(bottom: 10.h),
                          "Status",
                          "Date"),
                      rowTextsCommon(
                        "Lost",
                        AppFormatter.convertDate(
                          DateTime.now().toString(),
                          2026,
                        ),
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
                      Row(
                        children: [
                          Expanded(
                            child: BorderedTextArrowButton(
                              color: AppColors.lightred,
                              heading: "Basic information",
                              onTAp: () {
                                Get.toNamed(BasicInfomationScreen.routeName,
                                    arguments: {
                                      "id": _lostcontroller.selectedId
                                    });
                              },
                            ),
                          ),
                        ],
                      ),
                      gap2,
                      Divider(),
                      gap1,
                      AppTexts.Subheading(
                        "Follow-Up Information ",
                      ),
                      gap2,
                      CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                              "Type of visit ",
                              _lostcontroller.leadUpdate.value.typeOfVisit ??
                                  "No Data"),
                          rowTextsCommon(
                              "Construction type ",
                              _lostcontroller
                                      .leadUpdate.value.constructionType ??
                                  "No Data"),
                          if (constructionTypeName != null &&
                              constructionTypeName.isNotEmpty)
                            rowTextsCommon("Other Construction Name",
                                constructionTypeName),
                          rowTextsCommon(
                              "Stage of construction ",
                              _lostcontroller
                                      .leadUpdate.value.stageOfConstruction ??
                                  "No Data"),
                          rowTextsCommon(
                              "Lead Score ",
                              _lostcontroller.leadUpdate.value.leadScore ??
                                  "No Data"),
                          rowTextsCommon(
                              "Source ",
                              _lostcontroller.leadUpdate.value.leadSource ??
                                  "No Data"),
                          if ((_lostcontroller.isEdit.value
                                      ? _lostcontroller
                                          .viewlead.value.leadSource
                                      : _lostcontroller
                                          .leadUpdate.value.leadSource) !=
                                  "Own" &&
                              (_lostcontroller.isEdit.value
                                      ? _lostcontroller
                                          .viewlead.value.leadSource
                                      : _lostcontroller
                                          .leadUpdate.value.leadSource) !=
                                  "Dealer")
                            rowTextsCommon(
                              "Source Name",
                              _lostcontroller.isEdit.value
                                  ? _lostcontroller.viewlead.value.sourceName ??
                                      "No Data"
                                  : _lostcontroller
                                          .leadUpdate.value.sourceName ??
                                      "No Data",
                            ),
                          if ((_lostcontroller.leadUpdate.value.leadSource ==
                              "Dealer"))
                            rowTextsCommon(
                              "Dealer Name ",
                              _lostcontroller.leadUpdate.value.dealerName ??
                                  "No Data",
                            ),
                          rowTextsCommon(
                            "Total Deal volume",
                            "${AppFormatter.formatNumberFromStringtoDoblewithComas((double.tryParse(_lostcontroller.leadUpdate.value.totalDealVolume.toString()) ?? 0) != 0 ? (double.tryParse(_lostcontroller.leadUpdate.value.totalDealVolume.toString())?.toStringAsFixed(2) ?? "0") : _lostcontroller.leadUpdate.value.totalDealVolume.toString())} Ton",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.secondary,
                            ),
                          ),
                          if ((_lostcontroller.viewlead.value.lostV ?? 0) > 0)
                            rowTextsCommon(
                              "Lost volume ",
                              "${_lostcontroller.viewlead.value.lostV?.toStringAsFixed(2) ?? 0} Ton",
                            ),
                          if ((_lostcontroller.viewlead.value.wonVolume ?? 0) >
                              0)
                            rowTextsCommon(
                              "Won volume ",
                              "${_lostcontroller.viewlead.value.wonVolume?.toStringAsFixed(2)} Ton",
                            ),
                          if ((_lostcontroller.currentDealVolume) > 0)
                            rowTextsCommon(
                              "Balance Deal volume ",
                              "${_lostcontroller.currentDealVolume.toStringAsFixed(2)} Ton" ??
                                  "No Data",
                              padding: EdgeInsets.zero,
                            ),
                        ],
                      ),
                      gap2,
                      AppTexts.heading("Updated Follow-Up Information ",
                          fontWeight: FontWeight.w500, fontSize: 16.sp),
                      gap2,
                      CommonCurvedContentContainer(
                        backgroundColor: AppColors.primary,
                        children: [
                          rowTextsCommon(
                            "Lost  Volume ",
                            "${_lostcontroller.lostVolumeController.value.text ?? 0} Ton",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.secondaryThem,
                            ),
                          ),
                          rowTextsCommon(
                            "Lost To competitor ",
                            "${_lostcontroller.selectedCompetitor.value?.name ?? "No Data"} ",
                          ),
                          if (_lostcontroller.viewlead.value.lostToCompetitor
                                  ?.toLowerCase() ==
                              "others") ...[
                            rowTextsCommon(
                              "Other",
                              _lostcontroller.viewlead.value.othercompetitor ??
                                  "No Data",
                            ),
                          ],
                          AppTexts.fw4fz4("Reason for Lost ",
                              fontSize: 12.sp, fontWeight: FontWeight.w300),
                          SizedBox(
                            height: 5,
                          ),
                          AppTexts.fw4fz4(
                              _lostcontroller.reasonController.value.text ??
                                  "No Data"),
                          SizedBox(
                            height: 10,
                          ),
                          rowTextsCommon(
                            "Previous Brand ",
                            "${_lostcontroller.brand.value?.name ?? "No Data"} ",
                          ),
                          if (_lostcontroller.viewlead.value.previousBrand
                                  ?.toLowerCase() ==
                              "others") ...[
                            rowTextsCommon(
                              "Other",
                              _lostcontroller.otherBrandController.value.text ??
                                  "No Data",
                            ),
                          ],
                          rowTextsCommon(
                            "Previous Quantity ",
                            "${_lostcontroller.previousQuantityController.value.text ?? "0"} Ton",
                          ),
                          rowTextsCommon(
                            "Consumer Meet Conducted ",
                            _lostcontroller.consumerMeetConducted.value
                                    .toString() ??
                                "No Data",
                          ),
                          rowTextsCommon(
                            "Ring Test Conducted ",
                            _lostcontroller.ringTestConducted.value ??
                                "No Data",
                          ),
                          rowTextsCommon(
                            "Further Requirement ",
                            _lostcontroller.furtherRequirement.value
                                    .toString() ??
                                "No Data",
                          ),
                          rowTextsCommon(
                            "Further Volume ",
                            "${_lostcontroller.furtherVolumeController.value.text ?? "0"} Ton ",
                          ),
                        ],
                      ),
                      AppButton(
                        text: "Submit",
                        border: _lostcontroller.isBusy.value,
                        backgroundColor: AppColors.secondaryThem,
                        onPressed: () {
                          if (_lostcontroller.validateLostForm()) {
                            _lostcontroller.continuePress();
                          } else {
                            Get.snackbar(
                              "Incomplete Information",
                              "Please answer all required fields before submitting.",
                              backgroundColor: Colors.redAccent,
                              colorText: Colors.white,
                            );
                          }
                        },
                      ),
                    ],
                  );
                }),
              ),
            ))
          ],
        ),
      ),
    );
  }
}
