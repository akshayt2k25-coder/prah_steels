import 'package:flutter/widgets.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

Widget buildSellingItemContainer({
  required Color backgroundColor,
  required Color textColor,
  required String title,
  required String quantity,
}) {
  bool shouldShowRow = title.trim().isNotEmpty || quantity.trim().isNotEmpty;

  return Container(
    height: shouldShowRow ? 42 : 0,
    padding:
        shouldShowRow ? EdgeInsets.symmetric(horizontal: 12) : EdgeInsets.zero,
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(6),
    ),
    child: shouldShowRow
        ? Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppTexts.fw4fz4(
                title,
                color: textColor,
              ),
              Spacer(),
              AppTexts.fw4fz4(
                quantity,
                color: textColor,
              ),
            ],
          )
        : null,
  );
}
