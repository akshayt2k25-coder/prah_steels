import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/custom_reusable_listview_seperator.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/view/credit_notes_list_tile.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/view/credit_notes_detailedscreen.dart';
import 'package:prabhusteels/Dealer/feature/credit_notes/controller/credit_notes_controller.dart';
import 'package:prabhusteels/core/widgets/filter_section.dart';

class CreditNotesListScreen extends StatelessWidget {
  CreditNotesListScreen({super.key});
  CreditnoteController controller = Get.find();
  static const routeName = "/creditNotesListScreen";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            CusttomCommonAppBAr(appBArName: "Credit Notes"),
            Expanded(
                child: SingleChildScrollView(
                    child: Padding(
              padding: EdgeInsets.symmetric(
                  vertical: AppSpacings.marginHeight,
                  horizontal: AppSpacings.marginWidth),
              child: Column(
                children: [
                  SizedBox(
                    height: 40,
                    child: Obx(() {
                      return ListView.separated(
                        scrollDirection: Axis.horizontal,
                        separatorBuilder: (_, __) => const SizedBox(width: 10),
                        itemCount: controller.productsList.length,
                        itemBuilder: (context, index) {
                          final data = controller.productsList[index];
                          return Obx(() {
                            final isSelected =
                                controller.selectedProduct.value == data;
                            return FilterButton(
                              text: data.productName ?? "",
                              onTap: () => controller.selectProductType(data),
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
                  ),
                  gap2,
                  Obx(() {
                    return controller.isLoading.value
                        ? Center(
                            child: SpinKitDoubleBounce(
                            color: AppColors.secondaryThem,
                          ))
                        : controller.creditNotesList.value.isEmpty
                            ? Center(
                                child: AppTexts.fw4fz4("No results found."),
                              )
                            : ReusableListViewBuilder(
                                itemList: controller.creditNotesList,
                                itemBuilder: (context, index) {
                                  final createnotelist =
                                      controller.creditNotesList[index];
                                  return CreatenotesListScreen(
                                    model: createnotelist,
                                    onTap: () {
                                      if (createnotelist.orderId != null) {
                                        Get.toNamed(
                                          CreditnotesDetailedViewScreen
                                              .routeName,
                                          arguments: {
                                            "order_id": createnotelist.orderId
                                                .toString(),
                                            "credit_note_number": createnotelist
                                                .creditNoteNumber
                                                .toString(),
                                            "date":
                                                createnotelist.date.toString(),
                                          },
                                        );
                                      } else {
                                        debugPrint(
                                            "Order ID is null. Navigation canceled.");
                                      }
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
