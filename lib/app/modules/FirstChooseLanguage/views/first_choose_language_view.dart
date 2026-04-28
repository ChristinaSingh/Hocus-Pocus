import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common/colors.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/first_choose_language_controller.dart';

class FirstChooseLanguageView
    extends GetView<FirstChooseLanguageController> {
  const FirstChooseLanguageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),

              // ── Globe Icon ───────────────────────────────────
              Center(
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [primaryColor, primaryColor],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: primaryColor.withOpacity(0.25),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.language_rounded,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // ── Title (reactive — updates when locale changes) ──
              Center(
                child: Obx(() {
                  // Accessing selectedCode triggers rebuild on locale change
                  controller.selectedCode.value;
                  return Text(
                    StringConstants.selectLanguage.tr,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: primaryColor2,
                      letterSpacing: 0.2,
                    ),
                  );
                }),
              ),

              const SizedBox(height: 24),

              // ── Search Field ─────────────────────────────────
              Obx(() {
                controller.selectedCode.value; // reactive trigger
                return TextField(
                  onChanged: controller.onSearchChanged,
                  style: const TextStyle(fontSize: 14, color: primaryColor2),
                  decoration: InputDecoration(
                    hintText: StringConstants.searchLanguages.tr,
                    hintStyle:
                    const TextStyle(color: greyHint, fontSize: 14),
                    prefixIcon: const Icon(Icons.search_rounded,
                        color: greyHint, size: 20),
                    filled: true,
                    fillColor: textFieldColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding:
                    const EdgeInsets.symmetric(vertical: 14),
                  ),
                );
              }),

              const SizedBox(height: 20),

              // ── Section Label ────────────────────────────────
              Obx(() {
                controller.selectedCode.value;
                return Text(
                  StringConstants.allLanguages.tr,
                  style: const TextStyle(
                    fontSize: 13,
                    color: greyHint,
                    fontWeight: FontWeight.w500,
                  ),
                );
              }),

              const SizedBox(height: 10),

              // ── Language List ────────────────────────────────
              Expanded(
                child: Obx(() {
                  final langs = controller.filteredLanguages;
                  if (langs.isEmpty) {
                    return Center(
                      child: Text(
                        StringConstants.noLanguageFound.tr,
                        style: const TextStyle(color: greyHint),
                      ),
                    );
                  }
                  return ListView.separated(
                    itemCount: langs.length,
                    separatorBuilder: (_, __) =>
                    const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final lang = langs[index];
                      final isSelected =
                          controller.selectedCode.value == lang['code'];
                      return _LanguageTile(
                        flagCode: lang['flag']!,
                        name: lang['name']!,
                        native: lang['native']!,
                        code: lang['code']!,
                        isSelected: isSelected,
                        onTap: () =>
                            controller.selectLanguage(lang['code']!),
                      );
                    },
                  );
                }),
              ),

              const SizedBox(height: 16),

              // ── Continue Button ──────────────────────────────
              Obx(() => GestureDetector(
                onTap: controller.isLoading.value
                    ? null
                    : controller.onContinue,
                child: Container(
                  width: double.infinity,
                  height: 54,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(32),
                    gradient: const LinearGradient(
                      colors: [ primaryColor,primaryColor],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: primaryColor.withOpacity(0.30),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: controller.isLoading.value
                      ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2.5,
                    ),
                  )
                      : Text(
                    StringConstants.continueBtn.tr,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              )),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────
class _LanguageTile extends StatelessWidget {
  final String flagCode, name, native, code;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageTile({
    required this.flagCode,
    required this.name,
    required this.native,
    required this.code,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? primaryColor : Colors.transparent,
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 24,
              decoration: BoxDecoration(
                color: const Color(0xffF5F5F5),
                borderRadius: BorderRadius.circular(6),
              ),
              alignment: Alignment.center,
              child: Text(
                flagCode,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: primaryColor2,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? primaryColor : primaryColor2,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    native,
                    style:
                    const TextStyle(fontSize: 12, color: greyHint),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_rounded,
                  color: primaryColor, size: 20),
          ],
        ),
      ),
    );
  }
}