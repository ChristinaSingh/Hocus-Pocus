import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../data/apis/api_constants/api_url_constants.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/update_profile_controller.dart';

const _bg = Color(0xfffffbed);
const _primary = Color(0xffBD00DA);
const _dark = Color(0xff181C2E);
const _grey = Color(0xffADA4A5);
const _fieldBg = Color(0xffFFFFFF);
const _red = Color(0xffFF383C);

class UpdateProfileView extends GetView<UpdateProfileController> {
  const UpdateProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: _buildAppBar(),
      body: Obx(() {
        if (controller.isProfileFetching.value) {
          return const Center(
            child: CircularProgressIndicator(color: _primary),
          );
        }
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Avatar initial ───────────────────────────────────────────
                Center(child: _buildAvatarInitial(context)),
                const SizedBox(height: 32),

                // ── Full Name ────────────────────────────────────────────────
                _label(StringConstants.fullName.tr),
                const SizedBox(height: 8),
                _buildTextField(
                  controller: controller.fullNameController,
                  hint: StringConstants.enterYourFullName.tr,
                  icon: Icons.person_outline,
                  validator: (v) => v == null || v.trim().isEmpty
                      ? StringConstants.nameIsRequired.tr
                      : null,
                ),
                const SizedBox(height: 20),

                // ── Date of Birth ────────────────────────────────────────────
                _label(StringConstants.dateOfBirth.tr),
                const SizedBox(height: 8),
                _buildDateField(context),
                const SizedBox(height: 8),

                // ── Zodiac info banner ───────────────────────────────────────
                Obx(() {
                  if (controller.selectedDate.value == null) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: _primary.withOpacity(0.06),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: _primary.withOpacity(0.2)),
                      ),
                      child: Row(
                        children: [
                          const Text('🔮', style: TextStyle(fontSize: 16)),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              StringConstants.selectDobForZodiac.tr,
                              style: TextStyle(
                                fontSize: 12,
                                color: _primary.withOpacity(0.8),
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: _primary.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: _primary.withOpacity(0.25)),
                    ),
                    child: Row(
                      children: [
                        Text(
                          controller.zodiacSign.split(' ').first,
                          style: const TextStyle(fontSize: 22),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                controller.zodiacSign
                                    .split(' ')
                                    .skip(1)
                                    .join(' '),
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: _primary,
                                ),
                              ),
                              Text(
                                StringConstants.autoGeneratedFromDob.tr,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: _primary.withOpacity(0.7),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _primary.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            StringConstants.autoLabel.tr,
                            style: const TextStyle(
                              fontSize: 10,
                              color: _primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                const SizedBox(height: 20),

                // ── Gender ───────────────────────────────────────────────────
                _label(StringConstants.gender.tr),
                const SizedBox(height: 8),
                _buildGenderSelector(),
                const SizedBox(height: 20),

                // ── Relationship Status ──────────────────────────────────────
                _label(StringConstants.relationshipStatus.tr),
                const SizedBox(height: 8),
                _buildRelationshipSelector(),
                const SizedBox(height: 40),

                // ── Save Button ──────────────────────────────────────────────
                _buildSaveButton(),
                const SizedBox(height: 40),
              ],
            ),
          ),
        );
      }),
    );
  }

  // ── AppBar ─────────────────────────────────────────────────────────────────
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: _bg,
      surfaceTintColor: _bg,
      elevation: 0,
      centerTitle: true,
      leading: GestureDetector(
        onTap: () => Get.back(),
        child: Container(
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: _fieldBg,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: const Icon(Icons.arrow_back_ios_new, color: _dark, size: 18),
        ),
      ),
      title: Text(
        StringConstants.updateProfileTitle.tr,
        style: const TextStyle(
          color: _dark,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  // ── Avatar Initial (supports image upload) ───────────
  Widget _buildAvatarInitial(BuildContext context) {
    return Obx(() {
      controller.isLoading.value;
      controller.fullNameController;

      Widget content;
      if (controller.selectedImagePath.value.isNotEmpty) {
        content = ClipRRect(
          borderRadius: BorderRadius.circular(55),
          child: Image.file(
            File(controller.selectedImagePath.value),
            width: 110,
            height: 110,
            fit: BoxFit.cover,
          ),
        );
      } else if (controller.profilePictureUrl.value.isNotEmpty) {
        String urlString = controller.profilePictureUrl.value;
        if (!urlString.startsWith('http')) {
          urlString = '${ApiUrlConstants.imageBaseUrl}$urlString';
        }
        content = ClipRRect(
          borderRadius: BorderRadius.circular(55),
          child: CachedNetworkImage(
            imageUrl: urlString,
            width: 110,
            height: 110,
            fit: BoxFit.cover,
            placeholder: (context, url) =>
                const Center(child: CircularProgressIndicator(color: _primary)),
            errorWidget: (context, url, error) => Center(
              child: Text(
                controller.nameInitial,
                style: const TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: _primary,
                ),
              ),
            ),
          ),
        );
      } else {
        content = Center(
          child: Text(
            controller.nameInitial,
            style: const TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.bold,
              color: _primary,
            ),
          ),
        );
      }

      return GestureDetector(
        onTap: () => _showImagePickerBottomSheet(context),
        child: Stack(
          children: [
            Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: _primary, width: 3),
                color: _primary.withOpacity(0.12),
                boxShadow: [
                  BoxShadow(
                    color: _primary.withOpacity(0.2),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: content,
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: _primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.camera_alt,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  void _showImagePickerBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library, color: _primary),
                title: Text(StringConstants.photoLibrary.tr),
                onTap: () {
                  Get.back();
                  controller.pickImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera, color: _primary),
                title: Text(StringConstants.cameraOption.tr),
                onTap: () {
                  Get.back();
                  controller.pickImage(ImageSource.camera);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // ── Label ──────────────────────────────────────────────────────────────────
  Widget _label(String text) => Text(
    text,
    style: const TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: _dark,
      letterSpacing: 0.2,
    ),
  );

  // ── Text Field ─────────────────────────────────────────────────────────────
  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: validator,
      style: const TextStyle(color: _dark, fontSize: 15),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: _grey, fontSize: 14),
        prefixIcon: Icon(icon, color: _primary.withOpacity(0.7), size: 22),
        filled: true,
        fillColor: _fieldBg,
        contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: _primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: _red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: _red, width: 1.5),
        ),
      ),
    );
  }

  // ── Date Field ─────────────────────────────────────────────────────────────
  Widget _buildDateField(BuildContext context) {
    return Obx(() {
      final hasDate = controller.selectedDate.value != null;
      return GestureDetector(
        onTap: () => controller.selectDate(context),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            color: _fieldBg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: hasDate ? _primary : Colors.grey.shade200,
              width: hasDate ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.calendar_today_outlined,
                color: _primary.withOpacity(0.7),
                size: 22,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  hasDate
                      ? controller.formattedDate
                      : StringConstants.selectDateOfBirth.tr,
                  style: TextStyle(
                    fontSize: 15,
                    color: hasDate ? _dark : _grey,
                    fontWeight: hasDate ? FontWeight.w500 : FontWeight.normal,
                  ),
                ),
              ),
              Icon(
                Icons.arrow_drop_down_rounded,
                color: hasDate ? _primary : _grey,
                size: 26,
              ),
            ],
          ),
        ),
      );
    });
  }

  // ── Gender Selector ─────────────────────────────────────────────────────────
  Widget _buildGenderSelector() {
    return Obx(() {
      return Row(
        children: controller.genderOptions.map((g) {
          final isSelected = controller.selectedGender.value == g['value'];
          final emoji = g['value'] == 'male'
              ? '♂️'
              : g['value'] == 'female'
              ? '♀️'
              : '⚧️';
          return Expanded(
            child: GestureDetector(
              onTap: () => controller.selectGender(g['value']!),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: isSelected ? _primary : _fieldBg,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isSelected ? _primary : Colors.grey.shade200,
                    width: isSelected ? 2 : 1,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: _primary.withOpacity(0.25),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : [],
                ),
                child: Column(
                  children: [
                    Text(emoji, style: const TextStyle(fontSize: 20)),
                    const SizedBox(height: 4),
                    Text(
                      g['labelKey']!.tr,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isSelected ? Colors.white : _dark,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      );
    });
  }

  // ── Relationship Status Selector ────────────────────────────────────────────
  Widget _buildRelationshipSelector() {
    return Obx(() {
      return Wrap(
        spacing: 8,
        runSpacing: 8,
        children: controller.relationshipOptions.map((opt) {
          final isSelected =
              controller.selectedRelationshipStatus.value == opt['value'];
          return GestureDetector(
            onTap: () => controller.selectRelationshipStatus(opt['value']!),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? _primary : _fieldBg,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: isSelected ? _primary : Colors.grey.shade300,
                  width: isSelected ? 2 : 1,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: _primary.withOpacity(0.25),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : [],
              ),
              child: Text(
                opt['labelKey']!.tr,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : _dark,
                ),
              ),
            ),
          );
        }).toList(),
      );
    });
  }

  // ── Save Button ─────────────────────────────────────────────────────────────
  Widget _buildSaveButton() {
    return Obx(
      () => GestureDetector(
        onTap: controller.isLoading.value ? null : controller.updateProfile,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: controller.isLoading.value
                  ? [_primary.withOpacity(0.5), _primary.withOpacity(0.4)]
                  : [_primary, const Color(0xff9800B5)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: controller.isLoading.value
                ? []
                : [
                    BoxShadow(
                      color: _primary.withOpacity(0.35),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
          ),
          child: Center(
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
                    StringConstants.saveChanges.tr,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
