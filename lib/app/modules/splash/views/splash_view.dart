import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:hocus_pocus/app/common/colors.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/responsive_size.dart';
import '../../../data/constants/icons_constant.dart';
import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashScreenController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Obx(() {
        controller.count.value;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Image.asset(
                IconConstants.iSplashLogo,
                height: ResponsiveSize.height(context, 71.px),
                width: ResponsiveSize.width(context, 217.px),
              ),
            ),
          ],
        );
      }),
    );
  }
}
