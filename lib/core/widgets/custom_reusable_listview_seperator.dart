import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class ReusableListViewBuilder extends StatelessWidget {
  final List<dynamic> itemList;
  final Widget Function(BuildContext, int) itemBuilder;
  final EdgeInsetsGeometry padding;
  final ScrollPhysics physics;
  final bool shrinkWrap;
  final bool isDivider;

  const ReusableListViewBuilder({
    super.key,
    required this.itemList,
    required this.itemBuilder,
    this.padding = EdgeInsets.zero,
    this.physics = const ScrollPhysics(),
    this.shrinkWrap = true,
    this.isDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        shrinkWrap: shrinkWrap,
        padding: padding,
        physics: physics,
        itemCount: itemList.length,
        itemBuilder: itemBuilder,
        separatorBuilder: (context, index) => isDivider
            ? Divider(
                thickness: 1,
                color: AppColors.hintTextGrey,
              )
            : SizedBox()); // Use the passed item builder function
  }
}
