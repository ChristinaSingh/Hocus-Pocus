import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/nav_bar_controller.dart';

class NavBarView extends GetView<NavBarController> {
  const NavBarView({super.key});
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      controller.count.value;
      return PopScope(
        canPop: false,
        onPopInvoked: (didPop) async {
          if (didPop) return;
          controller.onClickBack();
        },
        child: Scaffold(
          extendBody: true,
          resizeToAvoidBottomInset: false,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          body: controller.body(),
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              color: primary3Color,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(24.px),
                topLeft: Radius.circular(24.px),
              ),
              boxShadow: [
                BoxShadow(blurRadius: 20, color: primaryColor.withOpacity(0.1)),
              ],
            ),
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 18.px,
                  vertical: 20.px,
                ),
                child: GNav(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.px,
                    vertical: 4.px,
                  ),
                  tabs: [
                    button(
                      selectImage: IconConstants.icHomeFill,
                      image: IconConstants.icHome,
                      text: StringConstants.home.tr,
                      index: 0,
                    ),
                    button(
                      selectImage: IconConstants.icHistoryFill,
                      image: IconConstants.icHistory,
                      text: StringConstants.history.tr,
                      index: 1,
                    ),
                    button(
                      selectImage: IconConstants.icTokenFill,
                      image: IconConstants.icToken,
                      text: StringConstants.tokens.tr,
                      index: 2,
                    ),
                    button(
                      selectImage: IconConstants.icSettingFill,
                      image: IconConstants.icSetting,
                      text: StringConstants.setting.tr,
                      index: 3,
                    ),
                  ],
                  selectedIndex: selectedIndex.value,
                  onTabChange: (index) {
                    selectedIndex.value = index;
                    controller.increment();
                  },
                ),
              ),
            ),
          ),
        ),
      );
    });
  }

  GButton button({
    required String selectImage,
    required String image,
    required String text,
    required int index,
  }) {
    return GButton(
      icon: Icons.add,
      leading: Column(
        children: [
          CommonWidgets.appIconsSvg(
            assetName: selectedIndex.value == index ? selectImage : image,
            width: 25.px,
            height: 25.px,
          ),
          SizedBox(height: 5.px),
          Text(
            text,
            style: selectedIndex.value == index
                ? MyTextStyle.titleStyleCustom(
                    12,
                    FontWeight.w800,
                    primaryColor,
                  )
                : MyTextStyle.titleStyleCustom(
                    12,
                    FontWeight.w400,
                    const Color(0xFF7B6F72),
                  ),
          ),
        ],
      ),
    );
  }
}
