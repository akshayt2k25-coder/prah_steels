import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Sm/features/sales_overview/controller/sales_overview_controller.dart';

class StockInsight_SfgridView {
  SalesOverviewController controller = Get.find();
  sfgrid_desktop() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SfDataGridTheme(
        data: SfDataGridThemeData(
          headerColor: Colors.grey.shade100,
        ),
        child: ScrollbarTheme(
          data: ScrollbarThemeData(
            thumbColor: MaterialStateProperty.all<Color>(AppColors.secondaryThem),
            thickness: MaterialStateProperty.all<double>(8),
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
            source: controller.sfdata!,
            columns: [
              GridColumn(
                columnWidthMode: ColumnWidthMode.fill,
                columnName: 'Product Type',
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
                    'Product Type',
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
                columnWidthMode: ColumnWidthMode.fill,
                columnName: 'Stock Quantity in TON',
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
                    'Stock Quantity in TON',
                    style: TextStyle(
                      color: AppColors.secondary,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.visible,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
