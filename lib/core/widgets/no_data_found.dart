import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class NoDataFound extends StatelessWidget {
  const NoDataFound({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
        child: AppTexts.fw4fz4("No results found."),
      );
  }
}