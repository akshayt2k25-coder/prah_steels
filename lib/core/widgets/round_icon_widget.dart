import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class AppcustomRoundIconWidegt extends StatelessWidget {
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;
  final double size;
  final VoidCallback? onTap;
  const AppcustomRoundIconWidegt(
      {super.key,
      required this.icon,
      this.backgroundColor = AppColors.lightGrey,
      this.onTap,
      this.iconColor = AppColors.secondary,
      this.size = 42});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onTap != null) {
          onTap!();
        }
      },
      child: CircleAvatar(
        backgroundColor: backgroundColor,
        radius: size / 2,
        child: Icon(
          icon,
          color: iconColor,
          size: size / 2,
        ),
      ),
    );
  }
}
