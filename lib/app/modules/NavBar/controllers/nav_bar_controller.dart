import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:hocus_pocus/app/modules/HistoryScreen/views/history_screen_view.dart';
import 'package:hocus_pocus/app/modules/SettingScreen/views/setting_screen_view.dart';
import 'package:hocus_pocus/app/modules/TokensScreen/views/tokens_screen_view.dart';

import '../../../common/common_widgets.dart';
import '../../home/views/home_view.dart';

final selectedIndex = 0.obs;

class NavBarController extends GetxController {
  final count = 0.obs;

  void increment() => count.value++;

  StatelessWidget body() {
    switch (selectedIndex.value) {
      case 0:
        return const HomeView();
      case 1:
        return const HistoryScreenView();
      case 2:
        return const TokensScreenView();
      case 3:
        return const SettingScreenView();
      default:
        return const HomeView();
    }
  }

  void onClickBack() {
    CommonWidgets.showAlertDialog(
      title: "Exit App",
      content: "Do you want to Exit from App",
      onPressedYes: () async {
        Get.back();
      },
    );
  }
}
