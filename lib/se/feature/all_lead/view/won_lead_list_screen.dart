import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/customTextField.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/Se/feature/home/screens/home_screen.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/common_list_tile.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/won_lead_list_preview_screen.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/won_lead_list_controller.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/won_lead_list_preview_controller.dart';

class WonLeadListScreen extends StatelessWidget {
  WonLeadListScreen({super.key});
  static const routeName = "/wonleadlistscreen";
  final WonLeadListController _controller = Get.find<WonLeadListController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Obx(() {
              return CusttomCommonAppBAr(
                leadingPress: () {
                  //Get.back();
                  Get.offAllNamed(HomeScreen.routeName);
                },
                appBArName: _controller.filter.value == "Opened"
                    ? "Lead Open"
                    : "Lead ${_controller.filter.value}",
              );
            }),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(() {
                      return Column(
                        children: [
                          textField(
                            hintText: "Search by customer name.....",
                            onChanged: (String seachkey) {
                              if (seachkey.isNotEmpty) {
                                _controller.getLeadList(seachkey ?? "null");
                              } else {
                                _controller.getLeadList("null");
                              }
                            },
                          ),
                          gap2,
                          _controller.leadList.value.isEmpty
                              ? Center(
                                  child: AppTexts.fw4fz4("No results found."),
                                )
                              : ReusableListViewBuilder(
                                  itemList: _controller.leadList.value,
                                  itemBuilder: (context, index) => Listalllead(
                                    model: _controller.leadList.value[index],
                                    onTap: () {
                                      if (Get.isRegistered<
                                          WonLeadListPreviewController>()) {
                                        Get.delete<
                                            WonLeadListPreviewController>();
                                      }
                                      Get.toNamed(
                                          WonLeadListPreviewScreen.routeName,
                                          arguments: {
                                            "id": _controller
                                                .leadList.value[index].vieLeadId
                                                .toString(),
                                            "name": _controller.leadList
                                                .value[index].customerName
                                          });
                                    },
                                  ),
                                ),
                        ],
                      );
                    })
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
