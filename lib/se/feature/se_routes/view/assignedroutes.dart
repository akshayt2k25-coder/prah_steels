import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/utils/app_formatter.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';
import 'package:flutter_expanded_tile/flutter_expanded_tile.dart';
import 'package:prabhusteels/Se/feature/se_routes/widget/route_listtile.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Se/feature/se_routes/controller/assigned_routes_controller.dart';

class AssignedRoutes extends StatelessWidget {
  AssignedRoutes({super.key});
  static const routeName = "/assignedRoutes";
  AssignedRoutesController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(appBArName: "Assigned Routes"),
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
                      gap,
                      Row(
                        children: [
                          AppTexts.fw4fz4("Date : ",
                              color: AppColors.secondaryLightText),
                          AppTexts.heading(
                              AppFormatter.formatDate(
                                "${DateTime.now()}",
                              ),
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500),
                        ],
                      ),
                      gap2,
                      AppTexts.fw4fz4(
                          "Your routes for this week, assigned by the Regional Sales Manager.",
                          color: AppColors.secondaryLightText,
                          fontSize: 12.sp),
                      gap1,
                      Divider(
                        color: AppColors.secondary,
                      ),
                      gap1,
                      AppTexts.fw4fz4(
                          "Plan your routes by day, select dealers and customers, and schedule visits.",
                          color: AppColors.secondaryLightText,
                          fontSize: 12.sp),
                      gap2,
                      if (controller.todayroutesList.isNotEmpty)
                        ExpandedTileList.separated(
                            // key: ValueKey(claimController.selectedCategories
                            //     .map(
                            //       (element) => "${element.id}-${element.name}",
                            //     )
                            //     .toList()
                            //     .join("")),
                            itemCount: controller.todayroutesList.value.length,
                            maxOpened: 1,
                            padding: EdgeInsets.zero,
                            physics: const NeverScrollableScrollPhysics(),
                            separatorBuilder: (context, index) => gap2,
                            initiallyOpenedControllersIndexes: [],
                            itemBuilder: (context, index, con) {
                              return ExpandedTile(
                                title: Text(""),
                                leading: Container(
                                  // child: Wrap(
                                  //   children: [
                                  //     AppTexts.fw4fz4(
                                  //         controller.todayroutesList[index]
                                  //                 .routeName ??
                                  //             "",
                                  //         fontWeight: FontWeight.w500),
                                  //     AppTexts.fw4fz4(
                                  //       " - ",
                                  //     ),
                                  //     AppTexts.fw4fz4(
                                  //       controller.todayroutesList[index]
                                  //               .locations
                                  //               ?.join(",") ??
                                  //           "",
                                  //       color: AppColors.secondaryThem,
                                  //     ),
                                  //     AppTexts.fw4fz4(
                                  //         " [${controller.todayroutesList[index].day}]",
                                  //         color: AppColors.secondaryLightText)
                                  //   ],
                                  // ),
                                  width:
                                      MediaQuery.of(context).size.width - 120.w,
                                  child: Text.rich(
                                    TextSpan(
                                      children: [
                                        TextSpan(
                                          text: controller
                                                  .todayroutesList[index]
                                                  .routeName ??
                                              "",
                                          style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 16.sp,
                                              color: AppColors.secondary),
                                        ),
                                        const TextSpan(
                                            text: " - ",
                                            style: TextStyle(
                                                fontWeight: FontWeight.w500,
                                                color: AppColors.secondary,
                                                fontSize: 16)),
                                        TextSpan(
                                          text: controller
                                                  .todayroutesList[index]
                                                  .locations
                                                  ?.join(", ") ??
                                              "",
                                          style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 16.sp,
                                              color: AppColors.secondaryThem),
                                        ),
                                        TextSpan(
                                          text:
                                              " [${controller.todayroutesList[index].day}]",
                                          style: TextStyle(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w400,
                                              color:
                                                  AppColors.secondaryLightText),
                                        ),
                                      ],
                                    ),
                                    maxLines: 6,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                theme: ExpandedTileThemeData(
                                  headerColor: AppColors.lightGrey,
                                  headerPadding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 15),
                                  headerSplashColor: AppColors.lightGrey,
                                  contentSeparatorColor: Colors.white,
                                  contentBackgroundColor: Colors.white,
                                  headerBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(
                                          color: con.isExpanded
                                              ? AppColors.secondaryThem
                                              : AppColors.lightGrey)),
                                  contentPadding:
                                      const EdgeInsets.symmetric(vertical: 0),
                                ),
                                trailing: Icon(
                                  Icons.keyboard_arrow_down,
                                  color: AppColors.secondary,
                                  size: 24,
                                ),
                                trailingRotation: 180,
                                contentseparator: 12,
                                controller: con,
                                content: Container(
                                  decoration: BoxDecoration(
                                      color: AppColors.lightGrey,
                                      borderRadius:
                                          BorderRadius.circular(12.r)),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 16),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        gap,
                                        AppTexts.fw4fz4(
                                            "Choose a day for this route based on your sales focus.",
                                            fontSize: 12.sp),
                                        gap2,
                                        CustomDropDownWidget<String>(
                                          title: "",
                                          // isBorder: false,
                                          suffixIconData:
                                              Icons.keyboard_arrow_down,
                                          getItemTAble: (ak) => ak ?? "",
                                          hintText: "",
                                          onSuffixIcon: () {},
                                          onChanged: (va) {
                                            controller.updateAssignedDay(
                                                index, va!);
                                            //   debugPrint(
                                            //     "_controller.customerType.value?.customerTypeId${_controller.customerType.value?.customerTypeId}"
                                            //   );
                                          },
                                          itemList: [
                                            "Monday",
                                            "Tuesday",
                                            "Wednesday",
                                            "Thursday",
                                            "Friday",
                                            "Saturday"
                                          ],
                                          selectedItem: controller
                                              .todayroutesList[index].day,
                                        ),
                                        gap2,
                                        AppTexts.fw4fz4(
                                            "Select Visit Points for This Route",
                                            fontWeight: FontWeight.w500),
                                        Obx(() {
                                          final customerList = controller
                                                  .todayroutesList[index]
                                                  .customers ??
                                              [];

                                          if (customerList.isEmpty) {
                                            return Center(
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(20.0),
                                                child: Text(
                                                  "No dealer assigned",
                                                  style: TextStyle(
                                                      fontSize: 16,
                                                      color: Colors.grey),
                                                ),
                                              ),
                                            );
                                          }

                                          return ReusableListViewBuilder(
                                            isDivider: false,
                                            itemList: customerList,
                                            itemBuilder: (context, index1) {
                                              return RouteListTile(
                                                leadingIconPress: () {
                                                  Get.toNamed(
                                                      AssignedRoutes.routeName);
                                                },
                                                isTrailing: false,
                                                isCheckedBox: true,
                                                isChecked: customerList[index1]
                                                        .reShedule ??
                                                    false,
                                                onChecked: (va) {
                                                  if (customerList[index1] !=
                                                      null) {
                                                    controller
                                                            .todayroutesList[index]
                                                            .customers?[
                                                        index1] = customerList[
                                                            index1]
                                                        .copyWith(
                                                            reShedule: va);
                                                  }
                                                  controller.todayroutesList
                                                      .refresh();
                                                },
                                                name: customerList[index1]
                                                        .customerName ??
                                                    "",
                                                subname: customerList[index1]
                                                        .customerType ??
                                                    "",
                                                status: "",
                                              );
                                            },
                                          );
                                        })

                                        // Obx(() {
                                        //   return ReusableListViewBuilder(
                                        //       isDivider: false,
                                        //       itemList: controller
                                        //               .todayroutesList[index]
                                        //               .customers ??
                                        //           [],
                                        //       itemBuilder: (context, index1) {
                                        //         return RouteListTile(
                                        //             leadingIconPress: () {
                                        //               Get.toNamed(AssignedRoutes
                                        //                   .routeName);
                                        //             },
                                        //             isTrailing: false,
                                        //             isCheckedBox: true,
                                        //             isChecked: controller
                                        //                     .todayroutesList[
                                        //                         index]
                                        //                     .customers?[index1]
                                        //                     .reShedule ??
                                        //                 false,
                                        //             onChecked: (va) {
                                        //               if (controller
                                        //                           .todayroutesList
                                        //                           .value[index]
                                        //                           .customers?[
                                        //                       index1] !=
                                        //                   null) {
                                        //                 controller
                                        //                             .todayroutesList[
                                        //                                 index]
                                        //                             .customers?[
                                        //                         index1] =
                                        //                     controller
                                        //                         .todayroutesList[
                                        //                             index]
                                        //                         .customers![
                                        //                             index1]
                                        //                         .copyWith(
                                        //                             reShedule:
                                        //                                 va);
                                        //               }
                                        //               controller.todayroutesList
                                        //                   .refresh();
                                        //             },
                                        //             name: controller
                                        //                     .todayroutesList[
                                        //                         index]
                                        //                     .customers?[index1]
                                        //                     .customerName ??
                                        //                 "",
                                        //             subname: controller
                                        //                     .todayroutesList[
                                        //                         index]
                                        //                     .customers?[index1]
                                        //                     .customerType ??
                                        //                 "",
                                        //             status: "");
                                        //       });
                                        // })
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }),
                      gap2,
                      AppButton(
                        backgroundColor: AppColors.secondaryThem,
                        text: "Schedule",
                        busy: controller.isBusy.value,
                        onPressed: () {
                          controller.routeReshedule();
                        },
                      )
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
