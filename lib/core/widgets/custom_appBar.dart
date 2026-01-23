import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/round_icon_widget.dart';

class CusttomCommonAppBAr extends StatefulWidget {
  final String appBArName;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final Function? leadingPress;
  final Function? trailingPress;
  final String? subTitle;
  final double? fontsize;
  final EdgeInsetsGeometry? padding;
  final bool isTextField;
  final Function? onChange;
  const CusttomCommonAppBAr(
      {super.key,
      required this.appBArName,
      this.leadingIcon,
      this.leadingPress,
      this.subTitle,
      this.fontsize,
      this.padding,
      this.isTextField = false,
      this.trailingPress,
      this.onChange,
      this.trailingIcon});

  @override
  State<CusttomCommonAppBAr> createState() => _CusttomCommonAppBArState();
}

class _CusttomCommonAppBArState extends State<CusttomCommonAppBAr> {
  TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    Future<bool> onWillPop() async {
      if (Get.key.currentState?.canPop() ?? false) {
        Get.back();

        return false; // Prevent default behavior
      } else {
        return true; // Allow default behavior if no routes to pop
      }
    }

    return WillPopScope(
      onWillPop: onWillPop,
      child: Container(
        width: MediaQuery.of(context).size.width,
        padding: widget.padding ??
            EdgeInsets.only(left: 15.w, right: 15.w, top: 10.h, bottom: 10.h),
        decoration: const BoxDecoration(
            color: AppColors.white,
            border: Border(
              bottom: BorderSide(
                color: AppColors.hintTextGrey,
                width: 1.0,
              ),
            )),
        child: Row(
          children: [
            AppcustomRoundIconWidegt(
              size: 40,
              icon: widget.leadingIcon ?? Icons.arrow_back,
              onTap: () {
                if (widget.leadingPress != null) {
                  widget.leadingPress!();
                } else {
                  onWillPop();
                }
              },
            ),
            SizedBox(
              width: 15.w,
            ),
            if (widget.isTextField) ...[
              Expanded(
                child: CustomAppBatTexField(
                  onChangeFunction: (va) {
                    if (widget.onChange != null) {
                      widget.onChange!(va);
                      setState(() {});
                    }
                  },
                  cntroler: controller,
                ),
              ),
            ] else ...[
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                      width: MediaQuery.of(context).size.width / 1.3,
                      child: AppTexts.heading(
                        widget.appBArName,
                        overflow: TextOverflow.ellipsis,
                        fontSize: widget.fontsize ?? 18.sp,
                      )),
                  if (widget.subTitle != null) ...[
                    AppTexts.fw4fz4(widget.subTitle ?? "",
                        color: AppColors.secondary.withOpacity(.7),
                        fontSize: 12.sp),
                  ]
                ],
              ),
            ],
            if (!widget.isTextField) Spacer(),
            if (widget.trailingPress != null)
              AppcustomRoundIconWidegt(
                size: 40,
                icon: widget.trailingIcon ?? Icons.list,
                onTap: () {
                  widget.trailingPress!();
                },
              ),
          ],
        ),
      ),
    );
  }
}

class CustomAppBatTexField extends StatefulWidget {
  final TextEditingController cntroler;
  const CustomAppBatTexField({
    super.key,
    required this.onChangeFunction,
    required this.cntroler,
  });

  final Function? onChangeFunction;

  @override
  State<CustomAppBatTexField> createState() => _CustomAppBatTexFieldState();
}

class _CustomAppBatTexFieldState extends State<CustomAppBatTexField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      // margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.1),
        borderRadius: BorderRadius.circular(AppRadii.small),
        border: Border.all(color: Colors.grey),
      ),
      child: TextFormField(
        controller: widget.cntroler,
        cursorColor: AppColors.secondary,
        style: const TextStyle(
          decoration: TextDecoration.none,
          decorationThickness: 0,
          color: Colors.black,
        ),
        onChanged: (String va) {
          if (widget.onChangeFunction != null) {
            widget.onChangeFunction!(va);
          }
        },
        decoration: InputDecoration(
          border: InputBorder.none,
          labelStyle: const TextStyle(color: Colors.black),
          prefixIcon: Container(
            height: 16,
            width: 16 + 9,
            padding: const EdgeInsets.only(right: 9),
            margin: const EdgeInsets.only(
              top: 7,
              bottom: 7,
              right: 9,
              left: 14,
            ),
            decoration: BoxDecoration(
              border: Border(
                right: BorderSide(
                  color: AppColors.white.withOpacity(0.5),
                ),
              ),
            ),
            child: Icon(Icons.search),
          ),
          suffixIcon: widget.cntroler.text.isNotEmpty
              ? IconButton(
                  icon: Icon(
                    Icons.close,
                    color: Colors.black,
                    size: 20.sp,
                  ),
                  onPressed: () {
                    widget.cntroler.clear();
                    if (widget.onChangeFunction != null) {
                      widget.onChangeFunction!('');
                    }
                    setState(() {});
                  },
                )
              : null,
          hintText: "Search",
          hintStyle: TextStyle(
            color: Colors.grey.withOpacity(.5),
            fontSize: 13.sp,
          ),
        ),
      ),
    );
  }
}
