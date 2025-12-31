import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    this.onPressed,
    required this.text,
    this.style,
    this.disabledStyle,
    this.textStyle = AppTextStyles.appButton,
    this.width,
    this.height = AppSizes.appButtonHeight,
    this.busy = false,
    this.shadow = false,
    this.border = false,
    this.padding = 0.0,
    this.iconData,
    this.backgroundColor,
    this.borderRadius,
  });

  final VoidCallback? onPressed;
  final String text;
  final ButtonStyle? style;
  final ButtonStyle? disabledStyle;
  final TextStyle textStyle;
  final double? width;
  final double padding;
  final double? height;
  final bool busy;
  final bool shadow;
  final bool border;
  final IconData? iconData;
  final BorderRadiusGeometry? borderRadius;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: shadow ? BoxDecoration(boxShadow: [AppShadows.shadow]) : null,
      child: TextButton(
        onPressed: !busy ? onPressed : null,
        style: TextButton.styleFrom(
          backgroundColor: backgroundColor ?? AppColors.secondary,
          elevation: AppElevations.appButton,
          padding: const EdgeInsets.all(AppPaddings.zero),
          shape: RoundedRectangleBorder(
            borderRadius:
                borderRadius ?? BorderRadius.circular(AppRadii.xSmall),
            side: BorderSide(
              color: AppColors.hintTextGrey,
              width: 1.0,
            ),
          ),
          foregroundColor: Colors.black,
        ),
        child: SizedBox(
          width: width,
          height: height,
          child: Center(
            child: !busy
                ? Padding(
                    padding: EdgeInsets.symmetric(horizontal: padding),
                    child: iconData != null
                        ? Icon(iconData, color: AppColors.white, size: 22.sp)
                        : Text(
                            text,
                            textAlign: TextAlign.center,
                            style: textStyle,
                          ),
                  )
                : SizedBox(
                    height: height,
                    width: height,
                    child: Padding(
                      padding: EdgeInsets.all(height! > 40 ? 16.0 : 8),
                      child: CircularProgressIndicator(
                        strokeWidth: 1,
                        color: textStyle.color,
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
