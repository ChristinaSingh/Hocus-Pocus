import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/language_controller.dart';

class LanguageView extends GetView<LanguageController> {
  const LanguageView({super.key});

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
              StringConstants.language.tr,
              style: TextStyle(
                fontSize: 14.px,
                fontWeight: FontWeight.w700,
                color: primaryColor2,
              ),
            ),
          ],
        ),
      ),
      body: Obx(() {
        final selected = controller.selectedCode.value;
        final loading = controller.isLoading.value;

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.px),
          child: Column(
            children: [
              SizedBox(height: 32.px),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 16.px,
                  vertical: 15.px,
                ),
                margin: EdgeInsets.symmetric(horizontal: 8.px),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.px),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _LanguageTile(
                      code: 'en',
                      label: StringConstants.english.tr,
                      selectedCode: selected,
                      isLoading: loading,
                      onTap: () => controller.selectLanguage('en'),
                    ),
                    Divider(
                      height: 32.px,
                      thickness: 0.8,
                      color: Colors.grey.shade100,
                    ),
                    _LanguageTile(
                      code: 'tr',
                      label: StringConstants.turkish.tr,
                      selectedCode: selected,
                      isLoading: loading,
                      onTap: () => controller.selectLanguage('tr'),
                    ),
                    Divider(
                      height: 32.px,
                      thickness: 0.8,
                      color: Colors.grey.shade100,
                    ),
                    _LanguageTile(
                      code: 'hi',
                      label: StringConstants.hindi.tr,
                      selectedCode: selected,
                      isLoading: loading,
                      onTap: () => controller.selectLanguage('hi'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

// ── Language Tile ─────────────────────────────────────────────────
class _LanguageTile extends StatelessWidget {
  final String code;
  final String label;
  final String selectedCode;
  final bool isLoading;
  final VoidCallback onTap;

  const _LanguageTile({
    required this.code,
    required this.label,
    required this.selectedCode,
    required this.isLoading,
    required this.onTap,
  });

  bool get isSelected => selectedCode == code;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: isLoading && !isSelected ? 0.45 : 1.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // ── Label ──────────────────────────────────────
            Text(
              label,
              style: TextStyle(
                fontSize: 16.px,
                fontWeight: FontWeight.w600,
                color: isSelected ? primaryColor : primaryColor2,
              ),
            ),

            // ── Radio / Spinner ────────────────────────────
            isLoading && isSelected
                ? SizedBox(
                    width: 22.px,
                    height: 22.px,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: primaryColor,
                    ),
                  )
                : AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 22.px,
                    height: 22.px,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? primaryColor : Colors.grey.shade400,
                        width: 2,
                      ),
                    ),
                    child: isSelected
                        ? Center(
                            child: Container(
                              width: 12.px,
                              height: 12.px,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: primaryColor,
                              ),
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
          ],
        ),
      ),
    );
  }
}
