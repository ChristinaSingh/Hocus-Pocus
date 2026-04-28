import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../common/colors.dart';
import '../../../data/constants/string_constants.dart';
import '../../../routes/app_pages.dart';

class ReadingFocusController extends GetxController {
  var selectedCategory = ''.obs;

  // Max 3 image slots. null = empty slot, String = file path.
  final images = List<String?>.filled(3, null).obs;

  final ImagePicker _picker = ImagePicker();

  // ─── Category ─────────────────────────────────────────────────────────────
  void selectCategory(String category) => selectedCategory.value = category;
  void onBackPressed() => Get.back();

  // ─── How many slots are filled ───────────────────────────────────────────
  int get filledCount => images.where((e) => e != null).length;
  List<String> get filledImages =>
      images.where((e) => e != null).cast<String>().toList();

  // ─── Pick for a specific slot (index) ────────────────────────────────────
  void pickForSlot(int index) {
    Get.bottomSheet(
      SourcePicker(
        onCamera: () {
          Get.back();
          _pickFromCamera(index);
        },
        onGallery: () {
          Get.back();
          _pickFromGallery(index);
        },
      ),
      backgroundColor: Colors.transparent,
      isScrollControlled: false,
    );
  }

  // ─── Remove an image ─────────────────────────────────────────────────────
  void removeImage(int index) {
    final updated = List<String?>.from(images);
    updated[index] = null;
    // Compact so empty gaps don't appear in the middle
    final filled = updated.where((e) => e != null).toList();
    while (filled.length < 3) {
      filled.add(null);
    }
    images.value = filled;
  }

  // ─── Camera ─────────────────────────────────────────────────────────────
  Future<void> _pickFromCamera(int index) async {
    if (Platform.isIOS) {
      final status = await _requestCameraPermission();
      if (status == PermissionStatus.permanentlyDenied) {
        _showSettingsDialog(StringConstants.camera.tr);
        return;
      }
      if (!status.isGranted) {
        _showError(StringConstants.cameraPermissionDenied.tr);
        return;
      }
    }
    try {
      final XFile? file = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );
      if (file != null) _setSlot(index, file.path);
    } catch (e) {
      _showError('${StringConstants.couldNotTakePhoto.tr}: $e');
    }
  }

  // ─── Gallery ─────────────────────────────────────────────────────────────
  Future<void> _pickFromGallery(int index) async {
    if (Platform.isIOS) {
      final status = await _requestGalleryPermission();
      if (status == PermissionStatus.permanentlyDenied) {
        _showSettingsDialog(StringConstants.photoLibrary.tr);
        return;
      }
      if (!status.isGranted && !status.isLimited) {
        _showError(StringConstants.galleryPermissionDenied.tr);
        return;
      }
    }
    try {
      final XFile? file = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      if (file != null) _setSlot(index, file.path);
    } catch (e) {
      _showError('${StringConstants.couldNotPickPhoto.tr}: $e');
    }
  }

  // ─── Set slot ─────────────────────────────────────────────────────────────
  void _setSlot(int index, String path) {
    final updated = List<String?>.from(images);
    updated[index] = path;
    images.value = updated;
  }

  // ─── iOS-only permissions ─────────────────────────────────────────────────
  Future<PermissionStatus> _requestCameraPermission() async {
    var status = await Permission.camera.status;
    if (status.isDenied) status = await Permission.camera.request();
    return status;
  }

  Future<PermissionStatus> _requestGalleryPermission() async {
    var status = await Permission.photos.status;
    if (status.isDenied) status = await Permission.photos.request();
    return status;
  }

  // ─── Dialog to open app settings ─────────────────────────────────────────
  void _showSettingsDialog(String permissionName) {
    Get.dialog(
      AlertDialog(
        title: Text('$permissionName ${StringConstants.permissionRequired.tr}'),
        content: Text(StringConstants.enablePermissionInSettings.tr),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(StringConstants.cancel.tr),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              openAppSettings();
            },
            child: Text(
              StringConstants.openSettings.tr,
              style: const TextStyle(color: Color(0xFFBD00DA)),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Error snack ──────────────────────────────────────────────────────────
  void _showError(String message) {
    Get.snackbar(
      StringConstants.error.tr,
      message,
      backgroundColor: Colors.red.shade100,
      colorText: Colors.red.shade900,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(20),
      borderRadius: 12,
      duration: const Duration(seconds: 3),
    );
  }

  // ─── Continue ─────────────────────────────────────────────────────────────
  void onContinuePressed() {
    if (selectedCategory.value.isEmpty) {
      Get.snackbar(
        StringConstants.selectionRequired.tr,
        StringConstants.pleaseSelectCategory.tr,
        backgroundColor: primaryColor,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(20),
        borderRadius: 12,
      );
      return;
    }

    if (filledImages.isEmpty) {
      Get.snackbar(
        StringConstants.imagesRequired.tr,
        StringConstants.pleaseUploadAtLeastOnePhoto.tr,
        backgroundColor: primaryColor,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(20),
        borderRadius: 12,
      );
      return;
    }

    Get.toNamed(
      Routes.COFFEE_RITUAL,
      arguments: {
        'category': selectedCategory.value.toLowerCase(),
        'images': filledImages,
      },
    );
  }
}

// ─── Category Model ────────────────────────────────────────────────────────────
class CategoryModel {
  final String titleKey;
  final String subtitleKey;
  final IconData icon;
  final String imagePath;
  final String iconPath;

  CategoryModel({
    required this.titleKey,
    required this.subtitleKey,
    required this.icon,
    required this.imagePath,
    required this.iconPath,
  });
}

// ─── Bottom sheet: Camera vs Gallery picker ───────────────────────────────────
class SourcePicker extends StatelessWidget {
  final VoidCallback onCamera;
  final VoidCallback onGallery;

  const SourcePicker({
    super.key,
    required this.onCamera,
    required this.onGallery,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            StringConstants.choosePhotoSource.tr,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: Color(0xFF181C2E),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: SourceOption(
                  icon: Icons.camera_alt_rounded,
                  label: StringConstants.camera.tr,
                  onTap: onCamera,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SourceOption(
                  icon: Icons.photo_library_rounded,
                  label: StringConstants.gallery.tr,
                  onTap: onGallery,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () => Get.back(),
              child: Text(
                StringConstants.cancel.tr,
                style: const TextStyle(
                  color: Color(0xFFBD00DA),
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class SourceOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const SourceOption({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: const Color(0xFFBD00DA).withOpacity(0.06),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFBD00DA).withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Icon(icon, color: const Color(0xFFBD00DA), size: 32),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF181C2E),
              ),
            ),
          ],
        ),
      ),
    );
  }
}