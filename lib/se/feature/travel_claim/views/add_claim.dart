import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/Se/feature/travel_claim/model/model_travelmethod.dart';
import 'package:prabhusteels/core/widgets/attachment/custom_attachment_widget.dart';
import 'package:prabhusteels/Se/feature/travel_claim/controller/travel_claim_controller.dart';

class AdddayendScreen extends StatelessWidget {
  AdddayendScreen({super.key});
  static const routeName = "/adddayendScreen";
  final TravelclaimController controller = Get.find<TravelclaimController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CusttomCommonAppBAr(appBArName: "Add Claim"),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight,
                  ),
                  child: Form(
                    key: controller.formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Obx(() => CustomDropDownWidget<Method>(
                              title: "Travel Method",
                              suffixIconData: Icons.keyboard_arrow_down,
                              getItemTAble: (value) => value.name ?? '',
                              hintText: "Select Travel Method",
                              onSuffixIcon: () {},
                              itemList:
                                  controller.travelMethods.value?.methods ?? [],
                              selectedItem:
                                  controller.selectedTravelMethod.value,
                              onChanged: (value) {
                                controller.selectedTravelMethod.value = value;
                                controller.chargePerKmController.text =
                                    value?.price.toString() ?? '0';
                              },
                            )),
                        gap2,
                        NewInputCard(
                          label: "Auto-filled based on travel method",
                          readOnly: true,
                          validatorMessage: "Please enter Charge For 1 KM",
                          controller: controller.chargePerKmController,
                          title: "Charge For 1 KM",
                          height: 80,
                        ),
                        gap2,
                        NewInputCard(
                          label: "Auto-filled based on travel method",
                          readOnly: true,
                          validatorMessage: "Please enter Kilometer Traveled",
                          controller: controller.kmTraveledController,
                          title: "Kilometer Traveled",
                          height: 80,
                        ),
                        gap2,
                        NewInputCard(
                          title: "Other Expense ",
                          prefixIcon: Icon(Icons.currency_rupee),
                          height: 80,
                          formatter: true,
                          textInputFormatter: [
                            FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*$')),
                          ],
                          label: "Enter Other Expense here",
                          validatorMessage: "Please enter Other Expense",
                          controller: controller.otherExpenseController,
                          validator: (value) {
                            controller.calculateTotalAmount();
                            return null;
                          },
                        ),
                        gap2,
                         NewInputCard(
                          title: "Route ",
                          height: 80,
                          label: "Enter your route ",
                          validatorMessage: "Please Enter your route",
                          controller: controller.remarksController,
                          validator: (value) {
                            return null;
                          },
                        ),
                        gap2,
                        NewInputCard(
                          title: "Remarks ",
                          height: 80,
                          label: "Enter your remarks ",
                          validatorMessage: "Please Enter your remarks",
                          controller: controller.remarksController,
                          validator: (value) {
                            return null;
                          },
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            gap2,
                            Obx(() {
                              return ImageWrap(
                                images: controller.selectedImages.value,
                                onDelete: (index) {
                                  controller.deleteSelectedImage(index);
                                },
                              );
                            }),
                            gap2,
                            CustomAttachmentWidget(
                              onSelect: (va) {
                                controller.addImages(va);
                              },
                            ),
                          ],
                        ),
                        gap2,
                        NewInputCard(
                          label:
                              "Auto-filled based on according to kilometer traveled and other expense",
                          readOnly: true,
                          validatorMessage: "Please enter Total Amount ",
                          controller: controller.totalAmountController,
                          title: "Total Amount ",
                          height: 80,
                        ),
                        gap2,
                        AppButton(
                          text: "Submit",
                          backgroundColor: AppColors.secondaryThem,
                          onPressed: () {
                            if (controller.formKey.currentState!.validate()) {
                              controller.submitForm();
                            }
                          },
                        ),
                        gap2,
                      ],
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
