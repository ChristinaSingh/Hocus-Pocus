import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hocus_pocus/app/common/colors.dart';
import 'package:hocus_pocus/app/data/constants/icons_constant.dart';
import 'package:hocus_pocus/app/data/constants/string_constants.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../controllers/agree_terms_controller.dart';

class AgreeTermsView extends GetView<AgreeTermsController> {
  const AgreeTermsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/images/agree_terms-image.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.3),
              BlendMode.darken,
            ),
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),

              // ── Main Card ────────────────────────────────────────────────
              Expanded(
                child: Center(
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 30),
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // ── App Icon ─────────────────────────────────────
                        CommonWidgets.appIcons(
                          assetName: IconConstants.aiIconAgree,
                          height: ResponsiveSize.height(context, 75.px),
                          width: ResponsiveSize.width(context, 75.px),
                          fit: BoxFit.cover,
                        ),
                        const SizedBox(height: 24),

                        // ── Title ────────────────────────────────────────
                        RichText(
                          text: TextSpan(
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                            children: [
                              TextSpan(
                                  text: StringConstants.agreeTermsTitle.tr),
                              TextSpan(
                                text: StringConstants
                                    .agreeTermsTitleHighlight.tr,
                                style: const TextStyle(color: primaryColor),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // ── Description ──────────────────────────────────
                        Text(
                          StringConstants.agreeTermsDescription.tr,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[700],
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 24),

                        // ── Entertainment Only Row ────────────────────────
                        _buildInfoRow(
                          context: context,
                          icon: IconConstants.icHeartAgree,
                          iconColor: const Color(0xFFE91EFF),
                          title: StringConstants
                              .agreeTermsEntertainmentTitle.tr,
                          description: StringConstants
                              .agreeTermsEntertainmentDesc.tr,
                        ),
                        const SizedBox(height: 16),

                        // ── Not Professional Advice Row ───────────────────
                        _buildInfoRow(
                          context: context,
                          icon: IconConstants.icLawAgree,
                          iconColor: primaryColor,
                          title:
                          StringConstants.agreeTermsAdviceTitle.tr,
                          description:
                          StringConstants.agreeTermsAdviceDesc.tr,
                        ),
                        const SizedBox(height: 24),

                        // ── Read Full Terms ───────────────────────────────
                        // GestureDetector(
                        //   onTap: controller.openFullTerms,
                        //   child: Text(
                        //     StringConstants.agreeTermsReadFull.tr,
                        //     style: const TextStyle(
                        //       fontSize: 12,
                        //       color: primaryColor,
                        //       fontWeight: FontWeight.w600,
                        //       decoration: TextDecoration.underline,
                        //       decorationColor: primaryColor,
                        //     ),
                        //   ),
                        // ),
                        const SizedBox(height: 20),

                        // ── Checkbox ─────────────────────────────────────
                        Obx(
                              () => GestureDetector(
                            onTap: controller.toggleAgreement,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AnimatedContainer(
                                  duration:
                                  const Duration(milliseconds: 200),
                                  width: 18,
                                  height: 18,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: primaryColor,
                                      width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(4),
                                    color: controller.isAgreed.value
                                        ? primaryColor
                                        : Colors.transparent,
                                  ),
                                  child: controller.isAgreed.value
                                      ? const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 10,
                                  )
                                      : null,
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  StringConstants
                                      .agreeTermsCheckboxLabel.tr,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[800],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // ── Get Started Button ────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
                child: Obx(
                      () => SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: controller.onGetStarted,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: controller.isAgreed.value
                            ? primaryColor
                            : Colors.grey[400],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        StringConstants.agreeTermsGetStarted.tr,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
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
      ),
    );
  }

  // ── Info Row Widget ─────────────────────────────────────────────────────────
  Widget _buildInfoRow({
    required BuildContext context,
    required String icon,
    required Color iconColor,
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonWidgets.appIcons(
          assetName: icon,
          height: ResponsiveSize.height(context, 40.px),
          width: ResponsiveSize.width(context, 40.px),
          fit: BoxFit.cover,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey[600],
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}