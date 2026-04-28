import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:hocus_pocus/app/common/colors.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/common_widgets.dart';
import '../../../common/progress_bar.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/privacy_policy_controller.dart';

class PrivacyPolicyView extends GetView<PrivacyPolicyController> {
  const PrivacyPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        surfaceTintColor: backgroundColor,
        automaticallyImplyLeading: false,
        // Hide default back button
        backgroundColor: backgroundColor,
        elevation: 0,
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                Get.back();
              },
              child: CommonWidgets.appIcons(
                assetName: IconConstants.icBack,
                height: 50.px,
                width: 50.px,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              StringConstants.privacyPolicy.tr,
              style: TextStyle(
                fontSize: 18,
                color: Color(0xFF181C2E), // dark text color
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
      body: Obx(() {
        controller.count.value;
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.all(20.px),
            child: ProgressBar(
              inAsyncCall: controller.isLoading.value,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 15.px,
                        vertical: 5.px,
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(height: 10.px),
                            Text(
                              StringConstants.privacyPolicy.tr,
                              style: MyTextStyle.titleStyle20bb,
                            ),
                            SizedBox(height: 20.px),

                            Text(
                              StringConstants.privacyPolicyEN.tr ?? '',
                              style: MyTextStyle.titleStyle12b,
                            ),
                            SizedBox(height: 20.px),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
