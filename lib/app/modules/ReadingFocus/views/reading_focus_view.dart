import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hocus_pocus/app/common/common_widgets.dart';
import 'package:hocus_pocus/app/data/constants/image_constants.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/colors.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/reading_focus_controller.dart';

class ReadingFocusView extends GetView<ReadingFocusController> {
  const ReadingFocusView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<CategoryModel> categories = [
      CategoryModel(
        titleKey: StringConstants.love,
        subtitleKey: StringConstants.loveSubtitle,
        icon: Icons.favorite,
        imagePath: ImageConstants.oneFocusReading,
        iconPath: IconConstants.icHeart,
      ),
      CategoryModel(
        titleKey: StringConstants.career,
        subtitleKey: StringConstants.careerSubtitle,
        icon: Icons.work,
        imagePath: ImageConstants.twoFocusReading,
        iconPath: IconConstants.icCareer,
      ),
      CategoryModel(
        titleKey: StringConstants.money,
        subtitleKey: StringConstants.moneySubtitle,
        icon: Icons.account_balance_wallet,
        imagePath: ImageConstants.thirdFocusReading,
        iconPath: IconConstants.icMoney,
      ),
      CategoryModel(
        titleKey: StringConstants.general,
        subtitleKey: StringConstants.generalSubtitle,
        icon: Icons.watch_later,
        imagePath: ImageConstants.fourthFocusReading,
        iconPath: IconConstants.icMoon,
      ),
    ];

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Back ──────────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GestureDetector(
                onTap: () => Get.back(),
                child: CommonWidgets.appIcons(
                  assetName: IconConstants.icBack,
                  height: 50.px,
                  width: 50.px,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ── Title ─────────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    StringConstants.readingFocusTitle.tr,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    StringConstants.chooseYourPath.tr,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ── Category Grid ─────────────────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.70,
                  ),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    return Obx(
                          () => CategoryCard(
                        category: category,
                        // ✅ FIX: Compare raw keys (without .tr)
                        isSelected: controller.selectedCategory.value == category.titleKey,
                        onTap: () => controller.selectCategory(category.titleKey),
                      ),
                    );
                  },
                ),
              ),
            ),

            // ── Photo Uploader ────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        StringConstants.uploadCoffeeCupPhotos.tr,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      Obx(
                            () => Text(
                          '${controller.filledCount}/3',
                          style: TextStyle(
                            fontSize: 12,
                            color: primaryColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // 3 fixed slots
                  Obx(
                        () => Row(
                      children: List.generate(3, (index) {
                        final path = controller.images[index];
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: index < 2 ? 20 : 0,
                            ),
                            child: ImageSlot(
                              path: path,
                              onTap: () => controller.pickForSlot(index),
                              onRemove: () => controller.removeImage(index),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),

                  const SizedBox(height: 6),
                  Text(
                    StringConstants.tapSlotToAddPhoto.tr,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xffADA4A5),
                    ),
                  ),
                ],
              ),
            ),

            // ── Continue Button ───────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 4, 10, 10),
              child: GestureDetector(
                onTap: controller.onContinuePressed,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(40),
                    boxShadow: [
                      BoxShadow(
                        color: primaryColor.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      StringConstants.continueText.tr,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Image Slot ─────────────────────────────────────────────────────────────────
class ImageSlot extends StatelessWidget {
  final String? path;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  const ImageSlot({
    super.key,
    required this.path,
    required this.onTap,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final isEmpty = path == null;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 90,
        decoration: BoxDecoration(
          color: isEmpty ? primaryColor.withOpacity(0.06) : Colors.transparent,
          border: Border.all(
            color: isEmpty ? primaryColor.withOpacity(0.4) : primaryColor,
            width: isEmpty ? 1.5 : 2,
            strokeAlign: BorderSide.strokeAlignInside,
          ),
          borderRadius: BorderRadius.circular(14),
        ),
        child: isEmpty
            ? Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.add_a_photo_rounded,
              color: primaryColor,
              size: 26,
            ),
            const SizedBox(height: 5),
            Text(
              StringConstants.add.tr,
              style: TextStyle(
                fontSize: 11,
                color: primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        )
            : Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(
                File(path!),
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.black.withOpacity(0.22),
                ),
                child: const Center(
                  child: Icon(
                    Icons.swap_horiz_rounded,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 4,
              right: 4,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onRemove,
                child: Container(
                  width: 22,
                  height: 22,
                  decoration: const BoxDecoration(
                    color: Colors.black54,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close,
                    color: Colors.white,
                    size: 13,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Category Card ──────────────────────────────────────────────────────────────
class CategoryCard extends StatelessWidget {
  final CategoryModel category;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  width: isSelected ? 4 : 2,
                  color: isSelected ? primaryColor : primary3Color,
                ),
                boxShadow: [
                  BoxShadow(
                    color: isSelected
                        ? primaryColor.withOpacity(0.3)
                        : Colors.black.withOpacity(0.1),
                    blurRadius: isSelected ? 15 : 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(isSelected ? 16 : 18),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Background gradient
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: _getGradientColors(category.titleKey),
                        ),
                      ),
                    ),
                    // Image
                    CommonWidgets.appIcons(
                      assetName: category.imagePath,
                      fit: BoxFit.cover,
                    ),
                    // Dark overlay
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.7),
                          ],
                        ),
                      ),
                    ),
                    // Content
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: primaryColor,
                              shape: BoxShape.circle,
                              border: Border.all(width: 2, color: primary3Color),
                            ),
                            child: Center(
                              child: CommonWidgets.appIcons(
                                assetName: category.iconPath,
                                width: 24,
                                height: 24,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            category.titleKey.tr, // ✅ Use .tr for display
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            category.subtitleKey.tr,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white.withOpacity(0.9),
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Check mark for selected
            if (isSelected)
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: primaryColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: primaryColor.withOpacity(0.5),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.check, color: Colors.white, size: 18),
                ),
              ),
          ],
        ),
      ),
    );
  }

  List<Color> _getGradientColors(String titleKey) {
    // ✅ Compare using the same raw keys
    switch (titleKey) {
      case StringConstants.love:
        return [const Color(0xFFFFB6C1), const Color(0xFFFF69B4)];
      case StringConstants.career:
        return [const Color(0xFF4A90E2), const Color(0xFF2C5F8D)];
      case StringConstants.money:
        return [const Color(0xFFFFD700), const Color(0xFFDAA520)];
      case StringConstants.general:
        return [const Color(0xFF6A5ACD), const Color(0xFF483D8B)];
      default:
        return [const Color(0xFF9370DB), const Color(0xFF8B008B)];
    }
  }
}