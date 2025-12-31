import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/app_texts.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/rowTexts_common.dart';
import 'package:prabhusteels/core/widgets/curvedbox_greycolor.dart';
import 'package:prabhusteels/Se/feature/all_lead/controller/open_lead_detailed_controller.dart';

class BasicInfomationScreen extends StatelessWidget {
  BasicInfomationScreen({super.key});
  static const routeName = "/basicInfomationScreen";
  late final _controller = Get.find<OpenLeadDeatiledController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CusttomCommonAppBAr(appBArName: "Basic information"),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacings.marginWidth,
                    vertical: AppSpacings.marginHeight),
                child: Form(
                  child: Obx(() {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        greyContentText(
                          "Customer details for this lead.",
                        ),
                        gap2,
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            rowTextsCommon(
                                "Type",
                                _controller.viewLead.value.customerType?.name ??
                                    "No Type"),
                            rowTextsCommon(
                                "Customer Name",
                                _controller.viewLead.value.customerName ??
                                    "Nil"),
                            AppTexts.fw4fz4("Address",
                                fontSize: 12.sp,
                                color: AppColors.secondary.withOpacity(.7)),
                            SizedBox(
                              height: 10.h,
                            ),
                            AppTexts.fw4fz4(
                              _controller.viewLead.value.address ?? "Nil",
                              fontSize: 12.sp,
                            ),
                            gap2,
                            rowTextsCommon(
                                "City",
                                _controller.viewLead.value.district?.name ??
                                    "No city"),
                            rowTextsCommon(
                                "Location",
                                _controller.viewLead.value.location ??
                                    "No Location"),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                AppTexts.fw4fz4(
                                  "Phone",
                                  fontSize: 12.sp,
                                  color: AppColors.secondary.withOpacity(.7),
                                ),
                                Spacer(),
                                GestureDetector(
                                  onTap: () {
                                    final phone =
                                        _controller.viewLead.value.phone;
                                    if (phone != null && phone.isNotEmpty) {
                                      _makeCall(phone);
                                    }
                                  },
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      const Icon(Icons.call,
                                          size: 18, color: Colors.green),
                                      SizedBox(width: 4.w),
                                      AppTexts.fw4fz4(
                                        _controller.viewLead.value.phone ??
                                            "Nil",
                                        fontSize: 12.sp,
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 12.w),
                                GestureDetector(
                                  onTap: () {
                                    final phone =
                                        _controller.viewLead.value.phone;
                                    if (phone != null && phone.isNotEmpty) {
                                      _openWhatsApp(phone);
                                    } else {
                                      print("Phone number is not available.");
                                    }
                                  },
                                  child: Image.asset(
                                    "asset/WhatsappIcon.png",
                                    width: 40,
                                    height: 40,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        gap2,
                        CommonCurvedContentContainer(
                          backgroundColor: AppColors.primary,
                          children: [
                            rowTextsCommon(
                                "District",
                                _controller.viewLead.value.district?.name ??
                                    "Nil"),
                            rowTextsCommon(
                              "Route",
                              _controller.viewLead.value.tripRoute?.routeName ??
                                  "Nil",
                              padding: EdgeInsets.zero,
                            ),
                          ],
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ))
          ],
        ),
      ),
    );
  }

  Future<void> _makeCall(String phone) async {
    final cleanPhone = phone.replaceAll(RegExp(r'\D'), '');
    final uri = Uri.parse('tel:$cleanPhone');

    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      Get.snackbar("Error", "Unable to make call");
    }
  }

  Future<void> _openWhatsApp(String phone) async {
    final cleanPhone = phone.replaceAll(RegExp(r'\D'), '');
    final formattedPhone =
        cleanPhone.length == 10 ? '91$cleanPhone' : cleanPhone;

    final uri = Uri.parse('https://wa.me/$formattedPhone');

    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      Get.snackbar("Error", "WhatsApp not installed");
    }
  }
}
