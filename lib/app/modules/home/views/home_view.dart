import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hocus_pocus/app/common/colors.dart';
import 'package:hocus_pocus/app/common/common_widgets.dart';
import 'package:hocus_pocus/app/data/constants/icons_constant.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';

import '../../../common/responsive_size.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.fetchHomeData,
          color: primaryColor,
          child: Column(
            children: [
              // ── Header ──────────────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Obx(
                      () => controller.isProfileFetching.value
                      ? _buildHeaderShimmer()
                      : _buildHeader(controller),
                ),
              ),

              // ── Category Cards Grid ──────────────────────────────────────────
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Obx(() {
                    if (controller.isLoading.value) {
                      return _buildGridShimmer(context);
                    }

                    if (controller.categories.isEmpty) {
                      return Center(
                        child: Text(
                          StringConstants.noCategoriesAvailable.tr,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      );
                    }

                    return GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio:
                        ResponsiveSize.width(context, 191.px) /
                            ResponsiveSize.height(context, 287.px),
                      ),
                      itemCount: controller.categories.length > 4
                          ? 4
                          : controller.categories.length,
                      itemBuilder: (context, index) {
                        final category = controller.categories[index];
                        return GridViewCard(
                          cardImage: controller.getCardImageById(category.id),
                          title: controller.getTranslatedName(category),
                          subtitle: controller.getTranslatedSubtitle(category),
                          label: controller.getTranslatedLabel(category),
                          canAfford: category.userCanAfford ?? true,
                          isFreeDaily: category.isFreeAvailable ?? false,
                          onTap: () => controller.openCategory(category),
                        );
                      },
                    );
                  }),
                ),
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(HomeController controller) {
    return Row(
      children: [
        GestureDetector(
          onTap: controller.navigateToUpdateProfile,
          child: CommonWidgets.imageView(
            image: controller.userProfileImage.value.isEmpty
                ? StringConstants.defaultNetworkImage
                : controller.userProfileImage.value,
            height: 50.px,
            width: 50.px,
            fit: BoxFit.cover,
            borderRadius: BorderRadius.circular(65.px),
            defaultNetworkImage: StringConstants.defaultNetworkImage,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(() {
                controller.count.value;
                return Text(
                  StringConstants.welcomeBack.tr,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF333333),
                    fontWeight: FontWeight.w600,
                  ),
                );
              }),
              Obx(() {
                controller.count.value;
                return Text(
                  controller.userName.value,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF333333),
                    fontWeight: FontWeight.w600,
                  ),
                );
              }),
            ],
          ),
        ),

        // Tokens badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFF00AAB3).withOpacity(0.24),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              CommonWidgets.appIcons(
                assetName: IconConstants.icChakra,
                height: 15.px,
                width: 15.px,
              ),
              const SizedBox(width: 6),
              Obx(
                    () => Text(
                  '${controller.userTokens.value}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF00AAB3),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 12),

        // Notification icon
        GestureDetector(
          onTap: controller.openNotifications,
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: primaryColor, width: 2),
            ),
            child: const Icon(
              Icons.notifications,
              color: primaryColor,
              size: 24,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGridShimmer(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio:
      ResponsiveSize.width(context, 191.px) /
          ResponsiveSize.height(context, 287.px),
      children: List.generate(4, (_) {
        return Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildHeaderShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 80,
                  height: 14,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  width: 130,
                  height: 11,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 80,
            height: 32,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ],
      ),
    );
  }
}

// ── GridViewCard ───────────────────────────────────────────────────────────────
class GridViewCard extends StatelessWidget {
  final String cardImage;
  final String title;
  final String subtitle;
  final String? label;
  final bool canAfford;
  final bool isFreeDaily;
  final VoidCallback onTap;

  const GridViewCard({
    super.key,
    required this.cardImage,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.label,
    this.canAfford = true,
    this.isFreeDaily = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Opacity(
        opacity: (!isFreeDaily && !canAfford) ? 0.8 : 1.0,
        child: SizedBox(
          width: ResponsiveSize.width(context, 191.px),
          height: ResponsiveSize.height(context, 287.px),
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset(
                  'assets/images/ic_home_card_bg.png',
                  width: ResponsiveSize.width(context, 191.px),
                  height: ResponsiveSize.height(context, 287.px),
                  fit: BoxFit.cover,
                ),
              ),
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Label at top
                      if (label != null && label!.isNotEmpty)
                        Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: isFreeDaily
                                  ? Colors.green.withOpacity(0.8)
                                  : Colors.orange.withOpacity(0.8),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              label!,
                              style: const TextStyle(
                                fontSize: 8,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        )
                      else
                        const Flexible(flex: 1, child: SizedBox.shrink()),

                      const Flexible(flex: 1, child: SizedBox.shrink()),

                      Center(
                        child: Container(
                          width: 72,
                          height: 72,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 24,
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(14),
                          child: Image.asset(cardImage, fit: BoxFit.contain),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Center(
                        child: Text(
                          title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Center(
                        child: Text(
                          subtitle,
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),

                      const Spacer(),

                      Center(
                        child: Image.asset(
                          'assets/images/ic_home_card_arrow.png',
                          width: 40,
                          height: 40,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              if (!isFreeDaily && !canAfford)
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.black45,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.lock,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}