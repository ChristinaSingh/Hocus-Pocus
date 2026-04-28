import 'dart:ui' as ui;

import 'package:flutter/animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../../../data/apis/api_methods/auth_service.dart';
import '../../../data/apis/api_models/coffee_reading_model.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/string_constants.dart';
import '../../../routes/app_pages.dart';

class CoffeeRitualController extends GetxController
    with GetTickerProviderStateMixin {
  late final AnimationController progressController;
  late final AnimationController circularProgressController;
  late final AnimationController pulseController;
  late final AnimationController crystalBallShineController;

  VideoPlayerController? videoPlayerController;

  var isInitialized = false.obs;
  var isVideoPlaying = false.obs;
  var progress = 0.0.obs;
  var progressText = StringConstants.analyzingCosmicPatterns.obs;
  var hasVideo = false.obs;
  var apiCompleted = false.obs;
  var apiError = ''.obs;

  ui.Image? globeImage;
  ui.Image? standImage;

  // Arguments from ReadingFocusController
  late final String category;
  late final List<String> imagePaths;

  final AuthService _authService = AuthService();

  Future<void> loadCrystalBallImage() async {
    final data = await rootBundle.load(IconConstants.onlyCircle);
    final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
    final frame = await codec.getNextFrame();
    globeImage = frame.image;
  }

  Future<void> loadCrystalBallImageStand() async {
    final data = await rootBundle.load(IconConstants.onlyStand);
    final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
    final frame = await codec.getNextFrame();
    standImage = frame.image;
  }

  @override
  void onInit() {
    super.onInit();

    // Read arguments passed from ReadingFocusController
    final args = Get.arguments as Map<String, dynamic>? ?? {};
    category = args['category'] as String? ?? StringConstants.general.tr;
    imagePaths = List<String>.from(args['images'] as List? ?? []);
    
    print("CoffeeRitualController initialized with category: $category and images: $imagePaths");

    loadCrystalBallImage();
    loadCrystalBallImageStand();
    _initializeAnimationControllers();
    _initializeVideo();
    _startLoadingWithApi();
  }

  void _initializeAnimationControllers() {
    progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    );

    circularProgressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    );

    pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    crystalBallShineController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  Future<void> _initializeVideo() async {
    try {
      videoPlayerController = VideoPlayerController.asset(
        "assets/animations/magic_animation.mp4",
      );
      await videoPlayerController!.initialize().timeout(
        const Duration(seconds: 3),
        onTimeout: () => throw Exception(StringConstants.videoInitTimeout.tr),
      );
      await videoPlayerController!.setLooping(true);
      await videoPlayerController!.setVolume(0.0);
      await videoPlayerController!.play();
      hasVideo.value = true;
      isVideoPlaying.value = true;
    } catch (error) {
      debugPrint("Video initialization error: $error");
      hasVideo.value = false;
      videoPlayerController?.dispose();
      videoPlayerController = null;
    } finally {
      isInitialized.value = true;
    }
  }

  void _startLoadingWithApi() {
    // Progress text updates
    progressController.addListener(() {
      progress.value = progressController.value;

      if (progress.value < 0.33) {
        progressText.value = StringConstants.analyzingCosmicPatterns;
      } else if (progress.value < 0.66) {
        progressText.value = StringConstants.readingMysticalSigns;
      } else if (progress.value < 0.99) {
        progressText.value = StringConstants.revealingYourDestiny;
      }

      // When animation finishes AND api is done → navigate
      if (progressController.isCompleted && apiCompleted.value) {
        _navigateToFortune();
      }
    });

    // Start animation (8 seconds)
    progressController.forward();
    circularProgressController.forward();

    // Call API simultaneously
    _callCoffeeReadingApi();
  }

  Future<void> _callCoffeeReadingApi() async {
    try {
      final result = await _authService.postCoffeeReading(
        question: category,
        imagePaths: imagePaths,
      );

      apiCompleted.value = true;

      // Store result for FortuneController to use
      Get.put<CoffeeReadingModel>(result, permanent: false);

      // If animation already done, navigate immediately
      if (progressController.isCompleted) {
        _navigateToFortune();
      }
    } catch (e) {
      final message = e.toString();

      // ✅ Handle incomplete profile (403)
      if (message.contains('403')) {
        apiCompleted.value = false;
        _showCompleteProfileDialog();
        return;
      } else {
        if (progressController.isCompleted) {
          _navigateToFortune();
        }
      }
      debugPrint('Deck fetch error: $e');
    }

    // Still navigate even on error; FortuneController handles null gracefully
  }

  void _showCompleteProfileDialog() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        backgroundColor: const Color(0xfffffbed),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xffBD00DA).withOpacity(0.1),
                ),
                child: const Center(
                  child: Text('🧙', style: TextStyle(fontSize: 36)),
                ),
              ),
              const SizedBox(height: 16),

              // Title
              Text(
                StringConstants.completeYourProfile.tr,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1A0033),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),

              // Subtitle
              Text(
                StringConstants.completeProfileCoffeeReadingMessage.tr,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black87,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

              // Update Profile button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.back(); // Close dialog
                    Get.back(); // Go back from tarot screen
                    Get.toNamed(Routes.UPDATE_PROFILE); // ✅ Navigate to profile
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffBD00DA),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    elevation: 0,
                  ),
                  child: Text(
                    StringConstants.updateProfile.tr,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Cancel button
              TextButton(
                onPressed: () {
                  Get.back(); // Close dialog
                  Get.back(); // Go back from tarot screen
                },
                child: Text(
                  StringConstants.maybeLater.tr,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  void _navigateToFortune() {
    // Prevent double navigation
    if (!Get.isRegistered<_NavigationGuard>()) {
      Get.put(_NavigationGuard());
      Get.toNamed(Routes.FORTUNE);
    }
  }

  void onBackPressed() => Get.back();

  @override
  void onClose() {
    progressController.dispose();
    circularProgressController.dispose();
    pulseController.dispose();
    crystalBallShineController.dispose();
    videoPlayerController?.dispose();
    super.onClose();
  }
}

// Simple guard to prevent double navigation
class _NavigationGuard {}