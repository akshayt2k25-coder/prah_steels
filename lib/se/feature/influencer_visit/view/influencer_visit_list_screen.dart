import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/Core/widgets/app_texts.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/customTextField.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';
import 'package:prabhusteels/Se/feature/home/screens/home_screen.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/view/create_influencer_visit.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/view/preview_influencervisit.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/view/influencer_visit_list_tile.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/controller/influencervisit_list_controller.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/controller/create_Influencer_visit_controller.dart';
import 'package:prabhusteels/Se/feature/influencer_visit/controller/preview_influencervisit_list_controller.dart';

class InfluencerVisitScreen extends StatelessWidget {
  InfluencerVisitScreen({super.key});
  InfluencerVisitListController controller = Get.find();
  static const routeName = "/influencerVisitScreen";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(
              appBArName: "Influencer Visit",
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
                                CreateInfluencerVisit_Controller>()) {
                              Get.delete<CreateInfluencerVisit_Controller>();
                            }
                            Get.toNamed(
                              CreateInfluenceerVisitScreen.routeName,
                            );
                            debugPrint("Create Influencer Visit tapped!");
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
                                  "Create Influencer Visit",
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
                      "All your Influencer visits are listed below for quick access and easy tracking."),
                  gap2,
                  textField(
                    hintText: "Search influencer name.....",
                    onChanged: (String seachkey) {
                      if (seachkey.isNotEmpty) {
                        controller.searchinfluencervisit(
                            searchkey: seachkey,
                            status: controller.status.value);
                        // id: controller.id);
                      } else {
                        controller.searchinfluencervisit(
                            searchkey: seachkey,
                            status: controller.status.value);
                      }
                    },
                  ),
                  gap2,
                  Obx(() {
                    return SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: 45,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          FilterButton(
                              text: "Open",
                              onTap: () {
                                controller.selectedFilter("open-list");
                                controller.status.value = "Opened";
                              },
                              backgroundColor:
                                  controller.filter.value == "open-list"
                                      ? AppColors.secondaryThem
                                      : AppColors.primary,
                              textStyle: TextStyle(
                                  color: controller.filter.value == "open-list"
                                      ? AppColors.white
                                      : AppColors.secondary)),
                          SizedBox(
                            width: 10.w,
                          ),
                          FilterButton(
                              text: "Won",
                              onTap: () {
                                controller.selectedFilter("won-list");
                                controller.status.value = "Won";
                              },
                              backgroundColor:
                                  controller.filter.value == "won-list"
                                      ? AppColors.secondaryThem
                                      : AppColors.primary,
                              textStyle: TextStyle(
                                  color: controller.filter.value == "won-list"
                                      ? AppColors.white
                                      : AppColors.secondary)),
                          SizedBox(
                            width: 10.w,
                          ),
                          FilterButton(
                              text: "Lost",
                              onTap: () {
                                controller.selectedFilter("lost-list");
                                controller.status.value = "Lost";
                              },
                              backgroundColor:
                                  controller.filter.value == "lost-list"
                                      ? AppColors.secondaryThem
                                      : AppColors.primary,
                              textStyle: TextStyle(
                                  color: controller.filter.value == "lost-list"
                                      ? AppColors.white
                                      : AppColors.secondary)),
                        ],
                      ),
                    );
                  }),
                  gap1,
                  Obx(() {
                    if (controller.filter.value == "won-list") {
                      return SizedBox(
                        height: 40.h,
                        child: Obx(() {
                          return ListView.separated(
                            scrollDirection: Axis.horizontal,
                            separatorBuilder: (_, __) =>
                                const SizedBox(width: 10),
                            itemCount: controller.productsList.length,
                            itemBuilder: (context, index) {
                              final data = controller.productsList[index];
                              return Obx(() {
                                final isSelected =
                                    controller.selectedProduct.value == data;
                                return FilterButton(
                                  text: data.productName ?? "",
                                  onTap: () =>
                                      controller.selectProductType(data),
                                  backgroundColor: isSelected
                                      ? AppColors.secondaryThem
                                      : AppColors.primary,
                                  textStyle: TextStyle(
                                    color: isSelected
                                        ? AppColors.white
                                        : AppColors.secondary,
                                  ),
                                );
                              });
                            },
                          );
                        }),
                      );
                    } else {
                      return const SizedBox();
                    }
                  }),
                  gap1,
                  Obx(() {
                    return controller.isBusy.value
                        ? Center(
                            child: SpinKitDoubleBounce(
                            color: AppColors.secondaryThem,
                          ))
                        : controller.influencervisitList.value.isEmpty
                            ? Center(
                                child: AppTexts.fw4fz4("No results found."),
                              )
                            : ReusableListViewBuilder(
                                itemList: controller.influencervisitList,
                                itemBuilder: (context, index) {
                                  final influencervisitist =
                                      controller.influencervisitList[index];
                                  return InfluencerVisitListScreen(
                                    model: influencervisitist,
                                    onTap: () {
                                      if (Get.isRegistered<
                                          PreviewInfluencerVisitListController>()) {
                                        Get.delete<
                                            PreviewInfluencerVisitListController>();
                                      }
                                      
                                      Get.toNamed(
                                          PreviewInfluencerVisitListScreen
                                              .routeName,
                                          arguments: {
                                            "id":
                                                influencervisitist.id.toString()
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
