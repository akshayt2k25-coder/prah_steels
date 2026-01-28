import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/customTextField.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/Se/feature/home/screens/home_screen.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/common_list_tile.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Se/feature/all_lead/view/open_lead_detailed_screen.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/open_lead_detailed_controller.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/open_lead_list_controller.dart';

class OpenLeadListScreen extends StatelessWidget {
  OpenLeadListScreen({super.key});
  static const routeName = "/openleadlistscreen";
  final OpenLeadListController _controller = Get.find<OpenLeadListController>();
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
                            onChanged: _controller.getLeadList,
                          ),
                          // textField(
                          //   hintText: "Search customer name.....",
                          //   onChanged: (String seachkey) {
                          //     if (seachkey.isNotEmpty) {
                          //       _controller.getLeadList(seachkey ?? "null");
                          //     } else {
                          //       _controller.getLeadList("null");
                          //     }
                          //   },
                          // ),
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
                                      debugPrint(
                                          " Lead id :${_controller.leadList[index].id.toString()}");
                                      if (Get.isRegistered<
                                          OpenLeadDeatiledController>()) {
                                        Get.delete<
                                            OpenLeadDeatiledController>(force: true);
                                      }
                                      Get.toNamed(
                                          OpenLeadDetailedScreen.routeName,
                                          arguments: {
                                            "id": _controller.leadList[index].id
                                                .toString(),
                                            "view_id": _controller
                                                .leadList[index].vieLeadId
                                                .toString(),
                                            "name": _controller
                                                .leadList[index].customerName,
                                            "date": _controller
                                                    .leadList[index].createdAt
                                                    ?.toString() ??
                                                '',
                                          });
                                      // _controller.filter.value == "Opened"
                                      //     ? Get.toNamed(
                                      //         OpenLeadDetailedScreen
                                      //             .routeName,
                                      //         arguments: {
                                      //             "id": _controller.leadList
                                      //                 .value[index].leadId
                                      //                 .toString(),
                                      //             "name": _controller.leadList
                                      //                 .value[index].customerName
                                      //           })
                                      //     : _controller.filter.value == "Won"
                                      //         ? Get.toNamed(
                                      //             WonPreviewScreen.routeName,
                                      //             arguments: {
                                      //                 "id": _controller.leadList
                                      //                     .value[index].leadId
                                      //                     .toString(),
                                      //                 "name": _controller
                                      //                     .leadList
                                      //                     .value[index]
                                      //                     .customerName
                                      //               })
                                      //         : Get.toNamed(
                                      //             LostdetailedScreen.routeName,
                                      //             arguments: {
                                      //                 "isEdit": true,
                                      //                 "id": _controller.leadList
                                      //                     .value[index].leadId
                                      //                     .toString(),
                                      //                 "name": _controller
                                      //                     .leadList
                                      //                     .value[index]
                                      //                     .customerName
                                      //               });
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
