import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/Sm/features/sales_overview/controller/sales_overview_controller.dart';

class SalesPerformance_SfgridView {
  SalesOverviewController controller = Get.find();
  sfgrid_desktop() {
    return ScrollbarTheme(
      data: ScrollbarThemeData(
        thumbColor: MaterialStateProperty.all<Color>(AppColors.secondaryThem),
        thickness: MaterialStateProperty.all<double>(5),
        radius: const Radius.circular(8),
      ),
      child: SfDataGrid(
        showVerticalScrollbar: true,
        showHorizontalScrollbar: true,
        isScrollbarAlwaysShown: true,
        verticalScrollPhysics: BouncingScrollPhysics(),
        horizontalScrollPhysics: BouncingScrollPhysics(),
        gridLinesVisibility: GridLinesVisibility.none,
        headerGridLinesVisibility: GridLinesVisibility.none,
        rowHeight: 52.h,
        headerRowHeight: 54.h,
        source: controller.sfdata_salesperformance!,
        // loadMoreViewBuilder:
        //     (BuildContext context, LoadMoreRows loadMoreRows) {
        //   Future<String> loadRows() async {
        //     await loadMoreRows();
        //     // if (controller.infinite_load == false) {
        //     //   await controller.GetData(is_scrolling: true);
        //     // }
        //     return Future<String>.value('Completed');
        //   }
        //   return FutureBuilder<String>(
        //     initialData: 'loading',
        //     future: loadRows(),
        //     builder: (context, snapShot) {
        //       if (snapShot.data == 'loading') {
        //         return Container(
        //             height: 50.0,
        //             color: AppColors.secondary,
        //             width: double.infinity,
        //             alignment: Alignment.center,
        //             child: const Center(
        //               child: CircularProgressIndicator(
        //                 strokeWidth: 0.7,
        //               ),
        //             ));
        //       } else {
        //         return SizedBox.fromSize(size: Size.zero);
        //       }
        //     },
        //   );
        // },
        columns: [
          GridColumn(
              width: 100,
              allowSorting: true,
              sortIconPosition: ColumnHeaderIconPosition.start,
              columnWidthMode: ColumnWidthMode.fill,
              visible: true,
              columnName: 'Region',
              label: Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                padding: EdgeInsets.all(10.0),
                alignment: Alignment.centerLeft,
                child: AutoSizeText(
                  'Region',
                  style: TextStyle(
                    color: AppColors.secondary,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.visible,
                ),
              )),
          GridColumn(
              width: 150,
              allowSorting: true,
              sortIconPosition: ColumnHeaderIconPosition.start,
              columnName: 'Employee Type',
              label: Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                padding: EdgeInsets.all(10.0),
                alignment: Alignment.centerLeft,
                child: AutoSizeText(
                  'Employee Type',
                  style: TextStyle(
                    color: AppColors.secondary,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.visible,
                ),
              )),
          GridColumn(
            width: 170,
            // columnWidthMode: ColumnWidthMode.fill,
            columnName: 'Name',
            label: Container(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: AppColors.hintTextGrey,
                    width: 1.0,
                  ),
                ),
              ),
              padding: EdgeInsets.all(10.0),
              alignment: Alignment.centerLeft,
              child: AutoSizeText(
                'Name',
                style: TextStyle(
                  color: AppColors.secondary,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.visible,
              ),
            ),
          ),
          GridColumn(
              width: 120,
              columnName: 'Selling Quantity (TON)',
              label: Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.hintTextGrey,
                      width: 1.0,
                    ),
                  ),
                ),
                padding: EdgeInsets.all(10.0),
                alignment: Alignment.centerRight,
                child: AutoSizeText(
                  'Selling Quantity (TON)',
                  style: TextStyle(
                    color: AppColors.secondary,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.visible,
                ),
              )),
        ],
      ),
    );
  }
}
