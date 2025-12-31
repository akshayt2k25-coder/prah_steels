import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/Core/widgets/app_texts.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/Se/feature/home/screens/home_screen.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/view/create_dealer_visit.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/view/dealer_visit_list_tile.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/view/preview_dealer_view_list.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/controller/dealervisit_list_controller.dart';
import 'package:prabhusteels/Se/feature/dealer_visit/controller/create_dealer_visit_controller.dart';

class DealervisitScreen extends StatelessWidget {
  DealervisitScreen({super.key});
  DealerVisitListController controller = Get.find();
  static const routeName = "/dealervisitScreen";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(
              appBArName: "Dealer Visit",
              leadingPress: () {
                Get.toNamed(HomeScreen.routeName);
              },
            ),
            Expanded(
                child: SingleChildScrollView(
                    child: Padding(
              padding: EdgeInsets.symmetric(
                  vertical: AppSpacings.marginHeight,
                  horizontal: AppSpacings.marginWidth),
              child: Column(
                children: [
                  greyContentText(
                      "Tap below to create a new visit, track engagement, and stay connected."),
                  gap2,
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            if (Get.isRegistered<
                                CreateDealerVisit_Controller>()) {
                              Get.delete<
                                  CreateDealerVisit_Controller>(); 
                            }
                            Get.toNamed(
                              CreateDealerVisitScreen.routeName,
                            );
                            debugPrint("Create Dealer Visit tapped!");
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: AppColors.hintTextGrey,
                                width: 1.5,
                              ),
                            ),
                            padding: EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Icon(Icons.add, color: Colors.black),
                                SizedBox(width: 20),
                                Text(
                                  "Create Dealer Visit",
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  Divider(
                    thickness: 1,
                    color: Colors.grey[400], 
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  greyContentText(
                      "All your dealer visits are listed below for quick access and easy tracking."),
                  gap2,
                  Obx(() {
                    return controller.dealervisitList.value.isEmpty
                        ? Center(
                            child: AppTexts.fw4fz4("No results found."),
                          )
                        : ReusableListViewBuilder(
                            itemList: controller.dealervisitList,
                            itemBuilder: (context, index) {
                              final dealervisitlist =
                                  controller.dealervisitList[index];
                              return DealervisitListScreen(
                                model: dealervisitlist,
                                onTap: () {
                                  Get.toNamed(
                                      PreviewDealerVisitListScreen.routeName,
                                      arguments: {
                                        "dealer_visit_id": dealervisitlist
                                            .dealerVisitId
                                            .toString()
                                      });
                                },
                              );
                            });
                  }),
                ],
              ),
            )))
          ],
        ),
      ),
    );
  }
}
