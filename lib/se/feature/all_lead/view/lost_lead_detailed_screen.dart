import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prabhusteels/core/widgets/app_texts.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/core/widgets/custom_borderArrowText.dart';
import 'package:prabhusteels/Se/core/network/custom_row_checked_box.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/model_brand.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/basic_infomation.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/model/competitor_model.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/lost_lead_controller.dart';

class LostLeaddetailedScreen extends StatelessWidget {
  LostLeaddetailedScreen({super.key});
  static const routeName = "/lostLeaddetailedScreen";
  late final _lostcontroller = Get.find<LeadLostController>();

  @override
  Widget build(BuildContext context) {
    final constructionTypeName = _lostcontroller.isEdit.value
        ? _lostcontroller.viewlead.value.constructiontypename
        : _lostcontroller.leadUpdate.value.constructiontypename;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() {
              return CusttomCommonAppBAr(
                  appBArName: _lostcontroller.customerName.value);
            }),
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
                      ...(_lostcontroller.isEdit.value
                          ? [
                              rowTextsCommon(
                                "Lost",
                                AppFormatter.convertDate(
                                  (_lostcontroller.viewlead.value.updatedAt
                                          ?.toString()) ??
                                      '',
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
                            ]
                          : [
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
                            ]),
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
                              _lostcontroller.isEdit.value == true
                                  ? _lostcontroller
                                          .viewlead.value.typeOfVisit ??
                                      "No Data"
                                  : _lostcontroller
                                          .leadUpdate.value.typeOfVisit ??
                                      "No Data"),
                          rowTextsCommon(
                              "Construction type ",
                              _lostcontroller.isEdit.value == true
                                  ? _lostcontroller
                                          .viewlead.value.constructionType ??
                                      "No Data"
                                  : _lostcontroller
                                          .leadUpdate.value.constructionType ??
                                      "No Data"),
                          if (constructionTypeName != null &&
                              constructionTypeName.isNotEmpty)
                            rowTextsCommon("Other Construction Name",
                                constructionTypeName),
                          rowTextsCommon(
                              "Stage of construction ",
                              _lostcontroller.isEdit.value == true
                                  ? _lostcontroller
                                          .viewlead.value.stageOfConstruction ??
                                      "No Data"
                                  : _lostcontroller.leadUpdate.value
                                          .stageOfConstruction ??
                                      "No Data"),
                          rowTextsCommon(
                              "Lead Score ",
                              _lostcontroller.isEdit.value == true
                                  ? _lostcontroller.viewlead.value.leadScore ??
                                      "No Data"
                                  : _lostcontroller
                                          .leadUpdate.value.leadScore ??
                                      "No Data"),
                          rowTextsCommon(
                              "Source ",
                              _lostcontroller.isEdit.value == true
                                  ? _lostcontroller.viewlead.value.leadSource ??
                                      "No Data"
                                  : _lostcontroller
                                          .leadUpdate.value.leadSource ??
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
                          if ((_lostcontroller.viewlead.value.leadSource ==
                              "Dealer"))
                            rowTextsCommon(
                              "Dealer Name ",
                              _lostcontroller.viewlead.value.dealers?.name ??
                                  "No Data",
                            ),
                          rowTextsCommon(
                            "Total Deal volume",
                            "${AppFormatter.formatNumberFromStringtoDoblewithComas((double.tryParse(_lostcontroller.viewlead.value.totalDealVolume.toString()) ?? 0) != 0 ? (double.tryParse(_lostcontroller.viewlead.value.totalDealVolume.toString())?.toStringAsFixed(2) ?? "0") : _lostcontroller.leadUpdate.value.totalDealVolume.toString())} Ton",
                            rightTextStyle: GoogleFonts.poppins(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.secondary,
                            ),
                          ),
                          if ((_lostcontroller.viewlead.value.lostV ?? 0) > 0)
                            rowTextsCommon(
                              "Lost volume ",
                              "${_lostcontroller.viewlead.value.lostV?.toStringAsFixed(2)} Ton",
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
                      if (_lostcontroller.isEdit.value) ...[
                        AppTexts.heading("Updated Follow-Up Information ",
                            fontWeight: FontWeight.w500, fontSize: 16.sp),
                        gap2,
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            rowTextsCommon(
                              "Lost Deal Volume ",
                              "${_lostcontroller.viewlead.value.lostVolume?.toStringAsFixed(2) ?? 0} Ton",
                              rightTextStyle: GoogleFonts.poppins(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.secondaryThem,
                              ),
                            ),
                            rowTextsCommon(
                              "Lost To competitor ",
                              "${_lostcontroller.viewlead.value.lostToCompetitor.toString() ?? "No Data"} ",
                            ),
                            if (_lostcontroller.viewlead.value.lostToCompetitor
                                    ?.toLowerCase() ==
                                "others") ...[
                              rowTextsCommon(
                                "Other",
                                _lostcontroller
                                        .viewlead.value.othercompetitor ??
                                    "No Data",
                              ),
                            ],
                            AppTexts.fw4fz4("Reason for Lost ",
                                fontSize: 12.sp, fontWeight: FontWeight.w300),
                            SizedBox(
                              height: 5,
                            ),
                            AppTexts.fw4fz4(
                                _lostcontroller.viewlead.value.reasonForLost ??
                                    "No Data"),
                            SizedBox(
                              height: 10,
                            ),
                            rowTextsCommon(
                              "Previous Brand ",
                              "${_lostcontroller.viewlead.value.previousBrand ?? "No Data"} ",
                            ),
                            if (_lostcontroller.viewlead.value.previousBrand
                                    ?.toLowerCase() ==
                                "others") ...[
                              rowTextsCommon(
                                "Other",
                                _lostcontroller.viewlead.value.brandName ??
                                    "No Data",
                              ),
                            ],
                            rowTextsCommon(
                              "Previous Quantity ",
                              "${_lostcontroller.viewlead.value.previousBrandQuantity?.toStringAsFixed(2) ?? "0"} Ton",
                            ),
                            rowTextsCommon(
                              "Consumer Meet Conducted ",
                              _lostcontroller.viewlead.value.customerMeet
                                      .toString() ??
                                  "No Data",
                            ),
                            rowTextsCommon(
                              "Ring Test Conducted ",
                              _lostcontroller.viewlead.value.ringTest
                                      .toString() ??
                                  "No Data",
                            ),
                            rowTextsCommon(
                              "Further Requirement ",
                              _lostcontroller.viewlead.value.furtherRequirement
                                      .toString() ??
                                  "No Data",
                            ),
                            rowTextsCommon(
                              "Further Volume ",
                              "${_lostcontroller.viewlead.value.furtherVolume?.toStringAsFixed(2) ?? "0"} Ton ",
                            ),
                          ],
                        ),
                      ] else ...[
                        AppTexts.heading("Update Follow-Up Information ",
                            fontWeight: FontWeight.w500, fontSize: 16.sp),
                        gap2,
                        greyContentText(
                          "Update the form and fields to follow up on this lead.",
                        ),
                        gap2,
                        Form(
                          key: _lostcontroller.formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              NewInputCard(
                                label: "Lost Volume ",
                                showValidator: true,
                                formatter: true,
                                textInputFormatter: [
                                  FilteringTextInputFormatter.allow(
                                      RegExp(r'^\d*\.?\d*$')),
                                ],
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Please enter previous quantity"; // Red error text
                                  }

                                  final number = double.tryParse(value);
                                  if (number == null) {
                                    return "Please enter a valid number"; // Red error text
                                  }

                                  final totalDealVolume = ((double.tryParse(
                                                  _lostcontroller.viewlead.value
                                                      .totalDealVolume
                                                      .toString()) ??
                                              0) !=
                                          0)
                                      ? double.tryParse(_lostcontroller
                                          .viewlead.value.totalDealVolume
                                          .toString())!
                                      : double.tryParse(_lostcontroller
                                              .leadUpdate.value.totalDealVolume
                                              .toString()) ??
                                          0;
                                  if (number > totalDealVolume) {
                                    return "Value must be less than or equal to ${totalDealVolume.toStringAsFixed(2)}"; // Red error text
                                  }
                                  return null; // No error
                                },
                                controller:
                                    _lostcontroller.lostVolumeController,
                                title: "Lost Volume In TON ",
                                height: 80,
                              ),
                              gap2,
                              CustomDropDownWidget<CompetitorModel>(
                                title: "Lost to Competitor ",
                                suffixIconData: Icons.keyboard_arrow_down,
                                getItemTAble: (ak) => ak.name ?? "",
                                hintText: "Select Lost to Competitor ",
                                isValidator: true,
                                onSuffixIcon: () {},
                                onChanged: (va) {
                                  _lostcontroller.selectCompetitor(va!);
                                },
                                itemList:
                                    _lostcontroller.competitorList.value ?? [],
                                selectedItem:
                                    _lostcontroller.selectedCompetitor.value,
                              ),
                              Obx(() {
                                final selectedCompititor =
                                    _lostcontroller.selectedCompetitor.value;
                                final isOther =
                                    selectedCompititor?.name?.toLowerCase() ==
                                        "others";
                                return isOther
                                    ? Column(
                                        children: [
                                          gap2,
                                          NewInputCard(
                                            label:
                                                "Enter other competitor name",
                                            validatorMessage:
                                                "Enter other competitor here",
                                            controller: _lostcontroller
                                                .otherCompetitorController,
                                            title: "Others",
                                            height: 80,
                                          ),
                                        ],
                                      )
                                    : const SizedBox.shrink();
                              }),
                              gap2,
                              NewInputCard(
                                label: "Enter reason here ",
                                showValidator: true,
                                readOnly: _lostcontroller.isEdit.value,
                                validatorMessage: "Enter reason here",
                                controller: _lostcontroller.reasonController,
                                title: "Reason for Lost ",
                                height: 80,
                              ),
                              gap2,
                              CustomDropDownWidget<ModelBrand>(
                                title: "Previous Brand ",
                                suffixIconData: Icons.keyboard_arrow_down,
                                getItemTAble: (ak) => ak.name ?? "",
                                hintText: "Select previous brand ",
                                isValidator: true,
                                onSuffixIcon: () {},
                                onChanged: (va) {
                                  _lostcontroller.selectBrand(va!);
                                },
                                itemList: _lostcontroller.brandList.value ?? [],
                                selectedItem: _lostcontroller.brand.value,
                              ),
                              gap2,
                              Obx(() {
                                final selectedBrand =
                                    _lostcontroller.brand.value;
                                final isOther =
                                    selectedBrand?.name?.toLowerCase() ==
                                        "others";
                                return isOther
                                    ? Column(
                                        children: [
                                          NewInputCard(
                                            label: "Enter other brand name",
                                            validatorMessage:
                                                "Enter other brand here",
                                            controller: _lostcontroller
                                                .otherBrandController,
                                            title: "Others",
                                            height: 80,
                                          ),
                                          gap2,
                                        ],
                                      )
                                    : const SizedBox.shrink();
                              }),
                              NewInputCard(
                                label: "Previous Quantity ",
                                showValidator: true,
                                formatter: true,
                                textInputFormatter: [
                                  FilteringTextInputFormatter.allow(
                                      RegExp(r'^\d*\.?\d*$')),
                                ],
                                validatorMessage:
                                    "Please enter previous quantity",
                                controller:
                                    _lostcontroller.previousQuantityController,
                                title: "Previous Quantity ",
                                height: 80,
                              ),
                              gap1,
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AppTexts.Subtext(
                                      "Consumer Meet Conducted",
                                      color:
                                          AppColors.secondary.withOpacity(.7),
                                      fontWeight: FontWeight.w500,
                                    ),
                                    gap1,
                                    Obx(() => RoundCheckbox(
                                          text: "YES",
                                          selected: _lostcontroller
                                                  .consumerMeetConducted
                                                  .value ==
                                              "Yes",
                                          onChanged: () {
                                            _lostcontroller
                                                .consumerMeetConducted
                                                .value = "Yes";
                                            _lostcontroller
                                                .showConsumerMeetError
                                                .value = false;
                                          },
                                        )),
                                    gap1,
                                    Obx(() => RoundCheckbox(
                                          text: "NO",
                                          selected: _lostcontroller
                                                  .consumerMeetConducted
                                                  .value ==
                                              "No",
                                          onChanged: () {
                                            _lostcontroller
                                                .consumerMeetConducted
                                                .value = "No";
                                            _lostcontroller
                                                .showConsumerMeetError
                                                .value = false;
                                          },
                                        )),
                                    Obx(() => _lostcontroller
                                            .showConsumerMeetError.value
                                        ? Padding(
                                            padding:
                                                const EdgeInsets.only(top: 4),
                                            child: Text(
                                              "Please select an option.",
                                              style: TextStyle(
                                                  color: Colors.red,
                                                  fontSize: 12),
                                            ),
                                          )
                                        : const SizedBox.shrink()),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AppTexts.heading(
                                      "Ring Test Conducted",
                                      color:
                                          AppColors.secondary.withOpacity(.7),
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    gap1,
                                    Obx(() => RoundCheckbox(
                                          text: "YES",
                                          selected: _lostcontroller
                                                  .ringTestConducted.value ==
                                              "Yes",
                                          onChanged: () {
                                            _lostcontroller.ringTestConducted
                                                .value = "Yes";
                                            _lostcontroller.showRingTestError
                                                .value = false;
                                          },
                                        )),
                                    gap1,
                                    Obx(() => RoundCheckbox(
                                          text: "NO",
                                          selected: _lostcontroller
                                                  .ringTestConducted.value ==
                                              "No",
                                          onChanged: () {
                                            _lostcontroller
                                                .ringTestConducted.value = "No";
                                            _lostcontroller.showRingTestError
                                                .value = false;
                                          },
                                        )),
                                    Obx(() => _lostcontroller
                                            .showRingTestError.value
                                        ? Padding(
                                            padding:
                                                const EdgeInsets.only(top: 4),
                                            child: Text(
                                              "Please select an option.",
                                              style: TextStyle(
                                                  color: Colors.red,
                                                  fontSize: 12),
                                            ),
                                          )
                                        : const SizedBox.shrink()),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AppTexts.heading(
                                      "Further Requirement",
                                      color:
                                          AppColors.secondary.withOpacity(.7),
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    gap1,
                                    Obx(() => RoundCheckbox(
                                          text: "YES",
                                          selected: _lostcontroller
                                                  .furtherRequirement.value ==
                                              "Yes",
                                          onChanged: () {
                                            _lostcontroller.furtherRequirement
                                                .value = "Yes";
                                            _lostcontroller
                                                .showFurtherRequirementError
                                                .value = false;
                                          },
                                        )),
                                    gap1,
                                    Obx(() => RoundCheckbox(
                                          text: "NO",
                                          selected: _lostcontroller
                                                  .furtherRequirement.value ==
                                              "No",
                                          onChanged: () {
                                            _lostcontroller.furtherRequirement
                                                .value = "No";
                                            _lostcontroller
                                                .showFurtherRequirementError
                                                .value = false;
                                          },
                                        )),
                                    Obx(() => _lostcontroller
                                            .showFurtherRequirementError.value
                                        ? Padding(
                                            padding:
                                                const EdgeInsets.only(top: 4),
                                            child: Text(
                                              "Please select an option.",
                                              style: TextStyle(
                                                  color: Colors.red,
                                                  fontSize: 12),
                                            ),
                                          )
                                        : const SizedBox.shrink()),
                                  ],
                                ),
                              ),
                              gap1,
                              NewInputCard(
                                label: "Enter further volume ",
                                showValidator: true,
                                formatter: true,
                                textInputFormatter: [
                                  FilteringTextInputFormatter.allow(
                                      RegExp(r'^\d*\.?\d*$')),
                                ],
                                validatorMessage: "Enter further volume here",
                                controller:
                                    _lostcontroller.furtherVolumeController,
                                title: "Further Volume ",
                                height: 80,
                              ),
                              gap2,
                            ],
                          ),
                        )
                      ],
                      _lostcontroller.isEdit.value
                          ? SizedBox()
                          : AppButton(
                              text: "Submit",
                              backgroundColor: AppColors.secondaryThem,
                              onPressed: () {
                                if (_lostcontroller.validateLostForm()) {
                                  _lostcontroller.gotoPreview();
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
