import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/customTextField.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/Se/feature/home/screens/home_screen.dart';
import 'package:prabhusteels/Se/feature/activity/view/activity_detailed_view.dart';
import 'package:prabhusteels/Se/feature/activity/view/activity_screen_list_tile.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Se/feature/activity/controller/actvitycontroller.dart';
import 'package:prabhusteels/Se/feature/activity/controller/view_activityController.dart';

class ActivityScreen extends StatelessWidget {
  ActivityScreen({super.key});
  static const routeName = "/activity";
  late final _controller = Get.find<ActivityController>();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(
              appBArName: "Activities",
              leadingPress: () {
                Get.toNamed(HomeScreen.routeName);
              },
            ),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Column(
                  children: [
                    textField(
                      hintText: "Search customer name.....",
                      onChanged: (String seachkey) {
                        if (seachkey.isNotEmpty) {
                          _controller.getActivityList(seachkey ?? "null");
                        } else {}
                      },
                    ),
                    gap,
                    Obx(() {
                      return _controller.activityList.value.isEmpty
                          ? Center(
                              child: AppTexts.fw4fz4("No activities assigned."),
                            )
                          : ReusableListViewBuilder(
                              shrinkWrap: true,
                              physics: ScrollPhysics(),
                              itemList: _controller.activityList.value,
                              itemBuilder: (context, index) => ActivityCard(
                                model: _controller.activityList.value[index],
                                onPress: () {
                                  debugPrint("object");
                                  if (Get.isRegistered<
                                      ViewActivityController>()) {
                                    Get.delete<ViewActivityController>();
                                  }
                                  Get.toNamed(
                                      EventTimeDetailedviewScreen.routeName,
                                      arguments: {
                                        "id": _controller
                                            .activityList.value[index].id
                                            .toString(),
                                      });
                                },
                                status: _controller
                                        .activityList.value[index].status ??
                                    "",
                              ),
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

// void _showModalSheet() {
//   Get.bottomSheet(
//     Container(
//         height: 250.0,
//         padding: EdgeInsets.symmetric(
//             horizontal: AppSpacings.marginWidth, vertical: 30.h),
//         decoration: BoxDecoration(
//             color: AppColors.primary,
//             borderRadius: BorderRadius.only(
//               topLeft: Radius.circular(12.r),
//               topRight: Radius.circular(12.r),
//             )),
//         child: Column(
//           children: [
//             RoundCheckbox(
//               text: "All",
//               onChanged: (p0) {},
//             ),
//             gap2,
//             RoundCheckbox(
//               text: "Completed",
//               onChanged: (p0) {},
//             ),
//             gap2,
//             RoundCheckbox(
//               text: "Pending",
//               onChanged: (p0) {},
//             ),
//             gap2,
//             SizedBox(
//               height: 10.h,
//             ),
//             Row(
//               children: [
//                 Expanded(
//                     child: AppButton(
//                   text: "Cancel",
//                   backgroundColor: AppColors.primary,
//                   textStyle: TextStyle(color: AppColors.secondary),
//                 )),
//                 SizedBox(
//                   width: 16.w,
//                 ),
//                 Expanded(child: AppButton(text: "Apply")),
//               ],
//             )
//           ],
//         )),
//   );
// }
