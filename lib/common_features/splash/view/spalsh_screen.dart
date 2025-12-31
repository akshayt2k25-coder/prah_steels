import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/common_features/splash/controller/splash_controller.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});
  static const routName = "/";
  final SplashController splashController = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: AppColors.primary,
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
          Column(
            // mainAxisSize: MainAxisSize.max,
            //  mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Spacer(flex: 9),
              SizedBox(
                  width: MediaQuery.of(context).size.width * 0.45,
                  child: Image.asset('lib/Se/asset/prabhusteels.png')),
              const Spacer(flex: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Streamlining Sales\nEfficiency and Insights",
                        style: AppTextStyles.app16B.copyWith(fontSize: 24),
                        textAlign: TextAlign.start,
                      ),
                      const SizedBox(
                        height: AppSpacings.xxLarge,
                      ),
                    ],
                  ),
                ),
              ),

              // Column(
              //   crossAxisAlignment: CrossAxisAlignment.start,
              //  // mainAxisAlignment: MainAxisAlignment.start,
              //   children: [
              // AppButton(
              //     busy: false,
              //     text: "Let’s Start",
              //     onPressed: () {
              //       Navigator.push(
              //           context,
              //           MaterialPageRoute(
              //             builder: (context) => const UserTypeChoosing(),
              //           ));
              //     }),
              //   ],
              // ),
              Spacer(
                flex: 1,
              )
            ],
          ),
        ],
      ),
    );
  }
}
