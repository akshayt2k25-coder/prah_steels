import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/Variables.dart';
import 'package:prabhusteels/core/widgets/app_button.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/common_features/auth/view/login_screen.dart';
import 'package:prabhusteels/common_features/splash/widgets/choose_card.dart';
import 'package:prabhusteels/core/utils/shared_preferences_data_provider.dart';

class UserTypeChoosing extends StatefulWidget {
  const UserTypeChoosing({super.key});
  static const routName = "/userTypeChoosing";
  @override
  State<UserTypeChoosing> createState() => _UserTypeChoosingState();
}

class _UserTypeChoosingState extends State<UserTypeChoosing> {
  late final _preferences = SharedPreferencesDataProvider();
  void chooseTypeFunc(String type) {
    _preferences.saveUserType(type);
    Variables.chooseType = type;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: AppColors.white,
      body: Stack(
        fit: StackFit.expand,
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Image.asset(
              "lib/Se/asset/splash.png",
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Spacer(flex: 3),
                SizedBox(
                    width: MediaQuery.of(context).size.width * 0.45,
                    child: Image.asset('lib/Se/asset/prabhusteels.png')),
                gap2,
                gap2,
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    AppTexts.fw4fz4("Choose your login type to proceed.",
                        fontSize: 16.sp),
                  ],
                ),
                gap2,
                Row(
                  children: [
                    Expanded(
                      child: ChooseCard(
                        name: "Sales Executive",
                        isSelected: Variables.chooseType == "SE",
                        clr: Variables.chooseType == "SE"
                            ? AppColors.secondaryThem
                            : null,
                        onTap: () {
                          chooseTypeFunc("SE");
                          setState(() {});
                        },
                      ),
                    ),
                  ],
                ),
                gap2,
                Row(
                  children: [
                    Expanded(
                      child: ChooseCard(
                        name: "Area Sales Officer",
                        isSelected: Variables.chooseType == "ASO",
                        clr: Variables.chooseType == "ASO"
                            ? AppColors.secondaryThem
                            : null,
                        onTap: () {
                          chooseTypeFunc("ASO");
                          setState(() {});
                        },
                      ),
                    ),
                  ],
                ),
                gap2,
                Row(
                  children: [
                    Expanded(
                      child: ChooseCard(
                        name: "District Sales Manager",
                        isSelected: Variables.chooseType == "DSM",
                        clr: Variables.chooseType == "DSM"
                            ? AppColors.secondaryThem
                            : null,
                        onTap: () {
                          chooseTypeFunc("DSM");
                          setState(() {});
                        },
                      ),
                    ),
                  ],
                ),
                gap2,
                Row(
                  children: [
                    Expanded(
                      child: ChooseCard(
                        name: "Regional Sales Manager",
                        isSelected: Variables.chooseType == "RSM",
                        clr: Variables.chooseType == "RSM"
                            ? AppColors.secondaryThem
                            : null,
                        onTap: () {
                          chooseTypeFunc("RSM");
                          setState(() {});
                        },
                      ),
                    ),
                  ],
                ),
                gap2,
                Row(
                  children: [
                    Expanded(
                      child: ChooseCard(
                        name: "Sales Manager",
                        isSelected: Variables.chooseType == "SM",
                        clr: Variables.chooseType == "SM"
                            ? AppColors.secondaryThem
                            : null,
                        onTap: () {
                          chooseTypeFunc("SM");
                          setState(() {});
                        },
                      ),
                    ),
                  ],
                ),
                gap2,
                Row(
                  children: [
                    Expanded(
                      child: ChooseCard(
                        name: "Dealer",
                        isSelected: Variables.chooseType == "Dealer",
                        clr: Variables.chooseType == "Dealer"
                            ? AppColors.secondaryThem
                            : null,
                        onTap: () {
                          chooseTypeFunc("Dealer");
                          setState(() {});
                        },
                      ),
                    ),
                  ],
                ),
                const Spacer(flex: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    AppButton(
                        busy: false,
                        text: "Proceed",
                        backgroundColor: AppColors.secondaryThem,
                        onPressed: () {
                          if (Variables.chooseType.isNotEmpty) {
                            Get.toNamed(LoginScreen.routeName);
                            //  Navigator.push(
                            // context,
                            // MaterialPageRoute(
                            //   builder: (context) =>  LoginScreen(),
                            // ));
                          } else {}
                        }),
                  ],
                ),
                Spacer(
                  flex: 1,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
