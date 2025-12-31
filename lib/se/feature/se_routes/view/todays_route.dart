import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/Se/feature/se_routes/widget/route_listtile.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Se/feature/se_routes/controller/today_routescontrolller.dart';

class TodaysRouteScreen extends StatelessWidget {
  TodaysRouteScreen({super.key});
  static const routeName = "/TodaysRouteScreen";
  TodayRoutescontrolller controller = Get.find();
  @override
  Widget build(BuildContext context) {
    String formattedDate =
        DateFormat('dd/MM/yyyy , EEEE').format(DateTime.now());
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CusttomCommonAppBAr(appBArName: "Today's Routes"),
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
                      SizedBox(
                        height: 5.h,
                      ),
                      Row(
                        children: [
                          AppTexts.fw4fz4("Date : ",
                              color: AppColors.secondaryLightText),
                          AppTexts.heading(formattedDate,
                              fontSize: 14.sp, fontWeight: FontWeight.w500),
                        ],
                      ),
                      gap2,
                      AppTexts.fw4fz4(
                        "Your dealers and customers for today",
                      ),
                      // rowTextsCommon("Route Name",
                      //     controller.todayroutesList[0].routeName),
                      gap2,
                      Container(
                        // height: 65,
                        padding: EdgeInsets.symmetric(
                            horizontal: 20.w, vertical: 10.h),
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                            color: AppColors.lightGrey,
                            borderRadius:
                                BorderRadius.all(Radius.circular(8.r))),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Row(
                            //   children: [
                            //     Expanded(
                            //       flex: 1,
                            //       child: AppTexts.fw4fz4(
                            //           controller
                            //               .todayroutesschedule.value.routeName
                            //               .toString(),
                            //           fontWeight: FontWeight.w500),
                            //     ),
                            //     AppTexts.fw4fz4(
                            //       " - ",
                            //     ),
                            //     Expanded(
                            //       flex: 10,
                            //       child: AppTexts.fw4fz4(
                            //           controller.todayroutesschedule.value
                            //                   .locations
                            //                   ?.join(",")
                            //                   .toString() ??
                            //               "",
                            //           color: AppColors.secondaryThem),
                            //     ),
                            //     AppTexts.fw4fz4(
                            //         "[${controller.todayroutesschedule.value.day.toString()}]",
                            //         color: AppColors.secondaryLightText)
                            //   ],
                            // ),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text:
                                        "${controller.todayroutesschedule.value.routeName ?? ''} - ",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 16.sp,
                                        color: AppColors.secondary),
                                  ),
                                  TextSpan(
                                    text:
                                        "${controller.todayroutesschedule.value.locations?.join(", ") ?? ''} ",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 16.sp,
                                        color: AppColors.secondaryThem),
                                  ),
                                  TextSpan(
                                    text:
                                        " [${controller.todayroutesschedule.value.day?.toString() ?? ''}]",
                                    style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.secondaryLightText),
                                  ),
                                ],
                              ),
                              maxLines: 5,
                            ),
                          ],
                        ),
                      ),
                      gap2,
                      if (controller.customersList.value?.isNotEmpty == true &&
                          controller.customersList.value != null)
                        ReusableListViewBuilder(
                            isDivider: false,
                            itemList: controller.customersList.value ?? [],
                            itemBuilder: (context, index) {
                              return RouteListTile(
                                  leadingIconPress: () {
                                    controller.changeroutestatus(
                                        customerId: controller
                                                .customersList.value?[index].id ??
                                            0,
                                        status: controller.customersList
                                                .value[index].customerType ??
                                            "");
                                  },

                                  onChecked: (va) {},
                                  name: controller.customersList.value[index]
                                          .customerName ??
                                      "",
                                  subname: controller.customersList.value[index]
                                          .customerType ??
                                      "",
                                  status: controller.customersList.value[index]
                                              .status ==
                                          null
                                      ? "Mark Done"
                                      : controller.customersList.value[index]
                                              .status ??
                                          "");
                            })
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
