import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hocus_pocus/app/common/colors.dart';
import 'package:hocus_pocus/app/data/constants/icons_constant.dart';
import 'package:hocus_pocus/app/data/constants/string_constants.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../data/constants/image_constants.dart';
import '../../../routes/app_pages.dart';
import '../controllers/welcome_controller.dart';

class WelcomeView extends GetView<WelcomeController> {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        top: false,
        bottom: false,
        child: Obx(() {
          // Reactively read locale so widget rebuilds when language changes
          controller.count.value;

          final languageCode = Get.locale?.languageCode;
          final welcomeImage = switch (languageCode) {
            'tr' => ImageConstants.imageWelcomePageTurkey,
            'hi' => ImageConstants.imgWelcomePageHindi,
            _ => ImageConstants.imageWelcomePage,
          };

          final icNext = switch (languageCode) {
            'tr' => IconConstants.icNextButtonTr,
            'hi' => ImageConstants.imgButtonHindi,
            _ => IconConstants.icNextButton,
          };

          return Stack(
            children: [
              // Background Image — switches with locale
              Positioned.fill(
                child: CommonWidgets.appIcons(
                  assetName: welcomeImage,
                  fit: BoxFit.cover,
                ),
              ),

              // Content
              SizedBox(
                width: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const SizedBox(height: 80),
                    SizedBox(height: ResponsiveSize.height(context, 30.px)),
                    Row(
                      children: [
                        SizedBox(width: 20),
                        InkWell(
                          onTap: () => Get.toNamed(Routes.AGREE_TERMS),
                          child: CommonWidgets.appIcons(
                            assetName: icNext,
                            height: ResponsiveSize.height(context, 50.px),
                            width: ResponsiveSize.width(context, 137.px),
                          ),
                        ),
                        const Spacer(),
                        InkWell(
                          onTap: () => Get.toNamed(Routes.AGREE_TERMS),
                          child: Text(
                            StringConstants.skip.tr, // ← localized
                            style: TextStyle(color: primaryColor, fontSize: 16),
                          ),
                        ),
                        SizedBox(width: 24.px),
                      ],
                    ),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
