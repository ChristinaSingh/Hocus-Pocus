import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/colors.dart' as AppColors;
import '../../../common/common_widgets.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/fortune_controller.dart';

class FortuneView extends GetView<FortuneController> {
  const FortuneView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ──────────────────────────────────────────────────────
            _buildHeader(),

            // ── Scrollable Content ──────────────────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  children: [
                    const SizedBox(height: 20),

                    // Coffee Cup Image
                    _buildCoffeeCupImage(),

                    const SizedBox(height: 30),

                    // Category Pills
                    _buildCategoryPills(),

                    const SizedBox(height: 40),

                    // Title
                    _buildTitle(),

                    const SizedBox(height: 24),

                    // Error state
                    _buildErrorState(),

                    // Symbols Detected Section
                    _buildSymbolsSection(),

                    // Interpretation Text
                    _buildInterpretationSection(),

                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),

            // ── Bottom Buttons ───────────────────────────────────────────────
            _buildBottomButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Get.back(),
            child: CommonWidgets.appIcons(
              assetName: IconConstants.icBack,
              height: 50.px,
              width: 50.px,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCoffeeCupImage() {
    return Container(
      height: 200,
      width: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor.withOpacity(0.2),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(100),
        child: Image.asset(
          'assets/images/img_cup_video.png',
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildCategoryPills() {
    return Obx(
          () => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildPillButton(
            icon: Icons.local_cafe,
            label: StringConstants.coffeeReading.tr,
          ),
          const SizedBox(width: 12),
          _buildPillButton(
            icon: controller.getCategoryIcon(),
            label: controller.category.value.isEmpty
                ? StringConstants.general.tr
                : controller.getLocalizedCategory(),
          ),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return Obx(
          () => Text(
        controller.currentReading.value.isEmpty
            ? '🔮 ${StringConstants.yourReading.tr}'
            : controller.currentReading.value,
        style: const TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildErrorState() {
    return Obx(() {
      if (controller.hasError.value) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.red.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.red.shade200),
          ),
          child: Text(
            controller.errorMessage.value,
            style: const TextStyle(
              color: Colors.red,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
        );
      }
      return const SizedBox.shrink();
    });
  }

  Widget _buildSymbolsSection() {
    return Obx(() {
      if (controller.symbolsDetected.isEmpty) {
        return const SizedBox.shrink();
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                Icons.auto_awesome,
                color: AppColors.primaryColor,
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                StringConstants.symbolsDetected.tr,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...controller.symbolsDetected.map(
                (symbol) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      symbol,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Divider(color: Colors.grey.shade200),
          const SizedBox(height: 24),
        ],
      );
    });
  }

  Widget _buildInterpretationSection() {
    return Obx(() {
      if (controller.interpretation.value.isEmpty) {
        return const SizedBox.shrink();
      }
      return _FortuneTextContent(
        text: controller.interpretation.value,
      );
    });
  }

  Widget _buildBottomButtons() {
    return Container(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Get Another Reading Button
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: controller.getAnotherReading,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
              child: Text(
                StringConstants.getAnotherReading.tr,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),


          // Row(
          //   children: [
          //     // Save Button
          //     Expanded(
          //       child: SizedBox(
          //         height: 56,
          //         child: OutlinedButton(
          //           onPressed: controller.saveReading,
          //           style: OutlinedButton.styleFrom(
          //             foregroundColor: AppColors.primaryColor,
          //             side: const BorderSide(
          //               color: AppColors.primaryColor,
          //               width: 2,
          //             ),
          //             shape: RoundedRectangleBorder(
          //               borderRadius: BorderRadius.circular(28),
          //             ),
          //           ),
          //           child: Text(
          //             StringConstants.save.tr,
          //             style: const TextStyle(
          //               fontSize: 18,
          //               fontWeight: FontWeight.w600,
          //             ),
          //           ),
          //         ),
          //       ),
          //     ),
          //
          //     const SizedBox(width: 16),
          //
          //     // Learn More Button
          //     Expanded(
          //       child: SizedBox(
          //         height: 56,
          //         child: ElevatedButton(
          //           onPressed: controller.learnMore,
          //           style: ElevatedButton.styleFrom(
          //             backgroundColor: AppColors.primaryColor,
          //             foregroundColor: Colors.white,
          //             elevation: 0,
          //             shape: RoundedRectangleBorder(
          //               borderRadius: BorderRadius.circular(28),
          //             ),
          //           ),
          //           child: Row(
          //             mainAxisAlignment: MainAxisAlignment.center,
          //             children: [
          //               const Icon(Icons.info_outline, size: 20),
          //               const SizedBox(width: 8),
          //               Text(
          //                 StringConstants.learnMore.tr,
          //                 style: const TextStyle(
          //                   fontSize: 12,
          //                   fontWeight: FontWeight.w600,
          //                 ),
          //               ),
          //             ],
          //           ),
          //         ),
          //       ),
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }

  Widget _buildPillButton({required IconData icon, required String label}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withOpacity(0.15),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.primaryColor, size: 20),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Fortune Text Content ──────────────────────────────────────────────────────
class _FortuneTextContent extends StatelessWidget {
  final String text;

  const _FortuneTextContent({required this.text});

  @override
  Widget build(BuildContext context) {
    // Split interpretation into paragraphs for better readability
    final paragraphs = text
        .split('\n\n')
        .where((p) => p.trim().isNotEmpty)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.menu_book, color: AppColors.primaryColor, size: 18),
            const SizedBox(width: 8),
            Text(
              StringConstants.yourReading.tr,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...paragraphs.map(
              (paragraph) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              paragraph.trim(),
              style: const TextStyle(
                fontSize: 16,
                height: 1.6,
                color: Colors.black87,
                letterSpacing: 0.3,
              ),
              textAlign: TextAlign.justify,
            ),
          ),
        ),
      ],
    );
  }
}