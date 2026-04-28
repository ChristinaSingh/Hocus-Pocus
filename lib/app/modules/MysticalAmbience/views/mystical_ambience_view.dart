import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';

import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/mystical_ambience_controller.dart';

class MysticalAmbienceView extends GetView<MysticalAmbienceController> {
  const MysticalAmbienceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        surfaceTintColor: backgroundColor,
        backgroundColor: backgroundColor,
        centerTitle: true,
        title: Row(
          children: [
            GestureDetector(
              onTap: () => Get.back(),
              child: CommonWidgets.appIcons(
                assetName: IconConstants.icBack,
                height: 50.px,
                width: 50.px,
              ),
            ),
            SizedBox(width: 16.px),
            Text(
              StringConstants.mysticalAmbienceguage.tr,
              style: TextStyle(
                fontSize: 14.px,
                fontWeight: FontWeight.w700,
                color: const Color(0xff181C2E),
              ),
            ),

            // ── Saving indicator ─────────────────────────────────────────────
            Obx(
              () => controller.isSaving.value
                  ? Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: primaryColor,
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
      body: Obx(() {
        // ── Shimmer while loading ────────────────────────────────────────────
        if (controller.isLoading.value) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.px),
            child: Column(
              children: [
                SizedBox(height: 34.px),
                _buildShimmerCard(),
              ],
            ),
          );
        }

        // ── Real content ─────────────────────────────────────────────────────
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.px),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 34.px),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // General Notification (local only)
                    Obx(
                      () => _buildSwitchTile(
                        title: StringConstants.generalNotification.tr,
                        value: controller.generalNotification.value,
                        onChanged: controller.toggleNotification,
                        icon: Icons.notifications_outlined,
                      ),
                    ),
                    _divider(),

                    // Sound — synced with API
                    Obx(
                      () => _buildSwitchTile(
                        title: StringConstants.sound.tr,
                        value: controller.soundS.value,
                        onChanged: controller.toggleSoundS,
                        icon: Icons.volume_up_outlined,
                      ),
                    ),
                    _divider(),

                    // Vibrate — synced with API
                    Obx(
                      () => _buildSwitchTile(
                        title: StringConstants.vibrate.tr,
                        value: controller.vibrate.value,
                        onChanged: controller.toggleVibrate,
                        icon: Icons.vibration_outlined,
                      ),
                    ),
                    _divider(),

                    // App Updates (local only)
                    Obx(
                      () => _buildSwitchTile(
                        title: StringConstants.appUpdates.tr,
                        value: controller.appUpdates.value,
                        onChanged: controller.toggleAppUpdates,
                        icon: Icons.system_update_outlined,
                        isLast: true,
                      ),
                    ),
                  ],
                ),
              ),

              // ── Language badge ─────────────────────────────────────────────
              const SizedBox(height: 20),
              // Obx(
              //       () => Container(
              //     padding: const EdgeInsets.symmetric(
              //         horizontal: 16, vertical: 14),
              //     decoration: BoxDecoration(
              //       color: Colors.white,
              //       borderRadius: BorderRadius.circular(16),
              //       boxShadow: [
              //         BoxShadow(
              //           color: Colors.black.withOpacity(0.05),
              //           blurRadius: 12,
              //           offset: const Offset(0, 4),
              //         ),
              //       ],
              //     ),
              //     child: Row(
              //       children: [
              //         Container(
              //           width: 40,
              //           height: 40,
              //           decoration: BoxDecoration(
              //             color: primaryColor.withOpacity(0.10),
              //             borderRadius: BorderRadius.circular(12),
              //           ),
              //           child: const Icon(Icons.language,
              //               color: primaryColor, size: 22),
              //         ),
              //         const SizedBox(width: 14),
              //         const Expanded(
              //           child: Text(
              //             'Language',
              //             style: TextStyle(
              //               fontSize: 16,
              //               fontWeight: FontWeight.w500,
              //               color: Color(0xff181C2E),
              //             ),
              //           ),
              //         ),
              //         Container(
              //           padding: const EdgeInsets.symmetric(
              //               horizontal: 12, vertical: 6),
              //           decoration: BoxDecoration(
              //             color: primaryColor.withOpacity(0.08),
              //             borderRadius: BorderRadius.circular(20),
              //             border: Border.all(
              //                 color: primaryColor.withOpacity(0.3)),
              //           ),
              //           child: Text(
              //             controller.language.value,
              //             style: const TextStyle(
              //               color: primaryColor,
              //               fontWeight: FontWeight.w600,
              //               fontSize: 13,
              //             ),
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
            ],
          ),
        );
      }),
    );
  }

  // ── Switch tile ────────────────────────────────────────────────────────────
  Widget _buildSwitchTile({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
    required IconData icon,
    bool isLast = false,
  }) {
    return Padding(
      padding: EdgeInsets.only(
        left: 4,
        right: 4,
        bottom: isLast ? 4 : 0,
        top: 4,
      ),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: primaryColor.withOpacity(0.10),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: primaryColor, size: 22),
        ),
        title: Text(title, style: MyTextStyle.titleStyle16bb),
        trailing: CupertinoSwitch(
          value: value,
          onChanged: onChanged,
          activeTrackColor: primaryColor,
          thumbColor: Colors.white,
        ),
      ),
    );
  }

  // ── Divider ────────────────────────────────────────────────────────────────
  Widget _divider() {
    return Divider(
      height: 1,
      indent: 16,
      endIndent: 16,
      color: Colors.grey.shade100,
    );
  }

  // ── Shimmer card ───────────────────────────────────────────────────────────
  Widget _buildShimmerCard() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: List.generate(4, (i) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 18,
                  ),
                  child: Row(
                    children: [
                      // Icon placeholder
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      const SizedBox(width: 14),
                      // Label placeholder
                      Expanded(
                        child: Container(
                          height: 14,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                      const SizedBox(width: 40),
                      // Toggle placeholder
                      Container(
                        width: 51,
                        height: 31,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ],
                  ),
                ),
                if (i < 3)
                  Divider(
                    height: 1,
                    indent: 16,
                    endIndent: 16,
                    color: Colors.grey.shade200,
                  ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
