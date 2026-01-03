import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/app_texts.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/new_input_card.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_route.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_district.dart';
import 'package:prabhusteels/Se/feature/create_lead/model/model_customertype.dart';
import 'package:prabhusteels/Se/feature/create_lead/controller/create_lead_controller.dart';
import 'package:prabhusteels/create_order/create_lead/model/lead_hive.dart';

class CreateLeadScreen extends StatelessWidget {
  CreateLeadScreen({super.key});
  static const routeName = "/createLeadScreen";
  late final _controller = Get.find<CreateLeadController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CusttomCommonAppBAr(appBArName: "Create Lead"),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Form(
                  key: _controller.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      greyContentText(
                          "Enter the customer's details in the fields below."),
                      gap2,
                      Obx(() {
                        return CustomDropDownWidget<ModelCustomerType>(
                          title: "Customer Type ",
                          suffixIconData: Icons.keyboard_arrow_down,
                          getItemTAble: (ak) => ak.customerTypeName ?? "",
                          hintText: "Select Customer Type",
                          onSuffixIcon: () {},
                          isValidator: true,
                          onChanged: (va) {
                            _controller.customerType.value = va;
                          },
                          itemList: _controller.customerTypeList.value,
                          selectedItem: _controller.customerType.value,
                        );
                      }),
                      gap2,
                      NewInputCard(
                        label: "Enter Customer Name",
                        showValidator: true,
                        validatorMessage: "Enter Customer Name ",
                        controller: _controller.customerNameContoller,
                        title: "Customer Name ",
                        height: 80,
                      ),
                      gap2,
                      NewInputCard(
                        label: "Enter Address ",
                        showValidator: true,
                        validatorMessage: "Enter Full Address ",
                        controller: _controller.addressContoller,
                        title: "Address ", height: 80,
                        // maxLines: 3,
                      ),
                      gap2,
                      NewInputCard(
                        label: "Enter City ",
                        showValidator: true,
                        validatorMessage: "Enter City ",
                        controller: _controller.cityContoller,
                        title: "City ",
                        height: 80,
                      ),
                      gap2,
                      NewInputCard(
                        label: "Enter Location ",
                        showValidator: true,
                        validatorMessage: "Enter Location ",
                        controller: _controller.locationContoller,
                        title: "Location ",
                        height: 80,
                      ),
                      gap2,
                      NewInputCard(
                        label: "Enter Phone Number ",
                        showValidator: true,
                        validatorMessage: "Enter Phone Number ",
                        formatter: true,
                        controller: _controller.phoneContoller,
                        title: "Phone ",
                        height: 80,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Enter Phone Number";
                          }
                          if (value.trim().length != 10) {
                            return "Phone number must be exactly 10 digits";
                          }
                          return null;
                        },
                      ),
                      gap2,
                      Obx(() {
                        return CustomDropDownWidget<ModelDistrict>(
                          title: "District ",
                          suffixIconData: Icons.keyboard_arrow_down,
                          getItemTAble: (ak) => ak.districtName ?? "",
                          hintText: "Select District ",
                          isValidator: true,
                          onSuffixIcon: () {},
                          onChanged: (va) {
                            _controller.selectdistrict(va!);
                          },
                          itemList: _controller.districtList.value,
                          selectedItem: _controller.district.value,
                        );
                      }),
                      gap2,
                      Obx(
                        () {
                          return CustomDropDownWidget<ModelRoute>(
                            title: "Route ",
                            suffixIconData: Icons.keyboard_arrow_down,
                            getItemTAble: (ak) =>
                                "${ak.routeName ?? ''} - ${ak.locations ?? ''}",
                            hintText: "Select Route ",
                            isValidator: true,
                            onSuffixIcon: () {},
                            onChanged: (va) {
                              _controller.selectroute(va!);
                            },
                            itemList: _controller.routesList.value,
                            selectedItem: _controller.route.value,
                          );
                        },
                      ),
                      gap2,
                      AppButton(
                        text: "Continue",
                        backgroundColor: AppColors.secondaryThem,
                        onPressed: () {
                          _controller.continuePress();
                        },
                      ),

// 👇 PLACE HERE
                      ValueListenableBuilder(
                        valueListenable:
                            Hive.box<LeadHiveModel>('offline_leads')
                                .listenable(),
                        builder: (_, Box<LeadHiveModel> box, __) {
                          final pending =
                              box.values.where((e) => !e.isSynced).length;

                          if (pending == 0) return const SizedBox();

                          return Padding(
                            padding: const EdgeInsets.only(top: 12),
                            child: Text(
                              "$pending lead(s) pending sync",
                              style: TextStyle(
                                color: Colors.orange,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ))
          ],
        ),
      ),
    );
  }
}
