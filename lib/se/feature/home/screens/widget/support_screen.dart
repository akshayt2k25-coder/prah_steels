import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/widgets/custom_appBar.dart';
import 'package:prabhusteels/core/widgets/custom_dropdown.dart';

class SupportScreen extends StatelessWidget {
  static const routeName = "/support_screen";
  const SupportScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CusttomCommonAppBAr(appBArName: "Support"),
          Expanded(
              child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                  vertical: AppSpacings.marginHeight,
                  horizontal: AppSpacings.marginWidth),
              child: Column(
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 2.5,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Spacer(),
                          Image(
                            image: AssetImage("lib/Se/asset/support.png"),
                            height: 87.h,
                          ),
                          gap2,
                          AppTexts.heading("Hello, How can\n we Help You?"),
                          Spacer(),
                          CustomDropDownWidget<String>(
                            title: "",
                            suffixIconData: Icons.navigate_next,
                            getItemTAble: (ak) => ak,
                            hintText: "Sent us an Email",
                            onSuffixIcon: () {},
                            onChanged: (va) {},
                            itemList: const [
                              "Sent us an Email",
                              "Sent us an Email2"
                            ],
                            selectedItem: "",
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ))
        ],
      ),
    );
  }
}
