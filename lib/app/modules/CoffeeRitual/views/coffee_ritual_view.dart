import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:video_player/video_player.dart';

import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/coffee_ritual_controller.dart';

class CoffeeRitualView extends GetView<CoffeeRitualController> {
  const CoffeeRitualView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header with back button
              _buildHeader(),

              const SizedBox(height: 20),

              // Coffee Cup with Circular Progress
              _buildCoffeeCupSection(),

              const SizedBox(height: 50),

              // Instruction Text
              _buildInstructionText(),

              const SizedBox(height: 30),

              // Progress Text and Bar
              _buildProgressSection(),

              const SizedBox(height: 20),

              // Crystal Ball at Bottom
              _buildCrystalBall(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 16,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              Get.back();
            },
            child: CommonWidgets.appIcons(
              assetName: IconConstants.icBack,
              height: 50.px,
              width: 50.px,
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                StringConstants.coffeeRitual.tr,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          const SizedBox(width: 50),
        ],
      ),
    );
  }

  Widget _buildCoffeeCupSection() {
    return AnimatedBuilder(
      animation: controller.pulseController,
      builder: (context, child) {
        final scale = 1.0 + (controller.pulseController.value * 0.05);
        return Transform.scale(
          scale: scale,
          child: SizedBox(
            width: 200,
            height: 200,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Circular Progress Indicator
                AnimatedBuilder(
                  animation: controller.circularProgressController,
                  builder: (context, child) {
                    return CustomPaint(
                      size: const Size(240, 240),
                      painter: CircularProgressPainter(
                        progress: controller.circularProgressController.value,
                        color: primaryColor,
                      ),
                    );
                  },
                ),

                // Video Player or Fallback Image
                _buildVideoOrFallback(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildVideoOrFallback() {
    return Obx(
          () => controller.hasVideo.value && controller.videoPlayerController != null
          ? Container(
        width: 240,
        height: 240,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: primaryColor.withOpacity(0.2),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipOval(
          child: FittedBox(
            fit: BoxFit.cover,
            child: SizedBox(
              width: controller.videoPlayerController!.value.size.width,
              height: controller.videoPlayerController!.value.size.height,
              child: VideoPlayer(
                controller.videoPlayerController!,
              ),
            ),
          ),
        ),
      )
          : Container(
        width: 240,
        height: 240,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: primaryColor.withOpacity(0.2),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipOval(
          child: CommonWidgets.appIcons(
            assetName: "assets/images/img_cup_video.png",
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget _buildInstructionText() {
    return Text(
      StringConstants.gentlySwirlCup.tr,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.black,
        height: 1.3,
      ),
    );
  }

  Widget _buildProgressSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Obx(
                    () => Text(
                  controller.progressText.value.tr,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ),
              Obx(
                    () => Text(
                  '${(controller.progress.value * 100).toInt()}%',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Progress Bar
          _buildProgressBar(),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    return Obx(
          () => ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Container(
          height: 12,
          decoration: BoxDecoration(
            color: primaryColor.withOpacity(0.2),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Stack(
            children: [
              // Animated Progress
              FractionallySizedBox(
                widthFactor: controller.progress.value,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFFF7F83),
                        Color(0xFF2700F6),
                      ],
                      stops: [0.0, 1.0],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCrystalBall() {
    return AnimatedBuilder(
      animation: controller.crystalBallShineController,
      builder: (context, child) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 40),
          child: CustomPaint(
            size: const Size(250, 280),
            painter: CrystalBallPainter(
              shineProgress: controller.crystalBallShineController.value,
              globeImage: controller.globeImage!,
              standImage: controller.standImage!,
            ),
          ),
        );
      },
    );
  }
}

// Circular Progress Painter
class CircularProgressPainter extends CustomPainter {
  final double progress;
  final Color color;

  CircularProgressPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 1.7;

    // Background circle (light)
    final backgroundPaint = Paint()
      ..color = color.withOpacity(0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius - 4, backgroundPaint);

    // Progress arc
    final progressPaint = Paint()
      ..shader = SweepGradient(
        colors: [color, color.withOpacity(0.5), color],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;

    final sweepAngle = 2 * math.pi * progress;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - 4),
      -math.pi / 2,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CircularProgressPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

// Crystal Ball Painter
class CrystalBallPainter extends CustomPainter {
  final double shineProgress;
  final ui.Image globeImage;
  final ui.Image standImage;

  CrystalBallPainter({
    required this.shineProgress,
    required this.globeImage,
    required this.standImage,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2 - 20);
    final radius = size.width * 0.30;

    // 🌑 Outer shadow for depth
    final outerShadowPaint = Paint()
      ..color = Colors.black.withOpacity(0.15)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 20);
    canvas.drawCircle(center.translate(0, 8), radius, outerShadowPaint);

    // 🔮 Globe background gradient (visible if image has transparency)
    final bgGradientPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFE0C3FC).withOpacity(0.8),
          const Color(0xFF8EC5FC).withOpacity(0.6),
          const Color(0xFFB8A4E8).withOpacity(0.7),
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, bgGradientPaint);

    // 🖼️ Image inside circle with proper clipping
    canvas.save();
    final clipPath = Path()
      ..addOval(Rect.fromCircle(center: center, radius: radius));
    canvas.clipPath(clipPath);

    final rect = Rect.fromCircle(center: center, radius: radius);

    // --- BOXFIT.COVER math ---
    final imageSize = Size(
      globeImage.width.toDouble() + -10,
      globeImage.height.toDouble() + -220,
    );

    final scale = math.max(
      rect.width / imageSize.width,
      rect.height / imageSize.height,
    );

    final dx = rect.left - (imageSize.width * scale - rect.width) / 2;
    final dy = rect.top - (imageSize.height * scale - rect.height) / 2;

    final shader = ImageShader(
      globeImage,
      TileMode.clamp,
      TileMode.clamp,
      (Matrix4.identity()
        ..translate(dx, dy + -30)
        ..scale(scale, scale))
          .storage,
    );

    final globePaint = Paint()..shader = shader;
    canvas.drawCircle(center, radius, globePaint);
    canvas.restore();

    // 💎 Glass overlay effect
    final glassGradient = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withOpacity(0.3),
          Colors.white.withOpacity(0.1),
          Colors.transparent,
          Colors.black.withOpacity(0.1),
        ],
        stops: const [0.0, 0.3, 0.7, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..blendMode = BlendMode.overlay;
    canvas.drawCircle(center, radius, glassGradient);

    // ✨ Inner glow (centered light)
    final innerGlowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.white.withOpacity(0.5),
          Colors.white.withOpacity(0.2),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius * 0.6));
    canvas.drawCircle(center, radius * 0.6, innerGlowPaint);

    // 🌟 Animated shine (sparkle effect)
    final shineAngle = shineProgress * 2 * math.pi;
    final shineX = center.dx + radius * 0.4 * math.cos(shineAngle);
    final shineY = center.dy + radius * 0.4 * math.sin(shineAngle);

    final shinePaint = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.white.withOpacity(0.9),
          Colors.white.withOpacity(0.5),
          Colors.white.withOpacity(0.1),
          Colors.transparent,
        ],
        stops: const [0.0, 0.3, 0.7, 1.0],
      ).createShader(
        Rect.fromCircle(center: Offset(shineX, shineY), radius: 35),
      )
      ..blendMode = BlendMode.plus;
    canvas.drawCircle(Offset(shineX, shineY), 35, shinePaint);

    // 💫 Secondary shine (opposite side for realism)
    final shineX2 =
        center.dx - radius * 0.3 * math.cos(shineAngle + math.pi / 3);
    final shineY2 =
        center.dy - radius * 0.3 * math.sin(shineAngle + math.pi / 3);
    final shine2Paint = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.white.withOpacity(0.6),
          Colors.white.withOpacity(0.2),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(center: Offset(shineX2, shineY2), radius: 20),
      )
      ..blendMode = BlendMode.plus;
    canvas.drawCircle(Offset(shineX2, shineY2), 20, shine2Paint);

    // 🔆 Edge highlight (top-left rim light)
    final rimHighlightPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.5, -0.5),
        radius: 0.8,
        colors: [
          Colors.white.withOpacity(0.6),
          Colors.white.withOpacity(0.2),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..blendMode = BlendMode.screen;
    canvas.drawCircle(center, radius, rimHighlightPaint);

    // 🪄 Ornate base/stand
    final basePath = Path();
    final baseCenter = Offset(center.dx, center.dy + radius + 40);

    // More elegant base shape
    basePath.moveTo(baseCenter.dx - 100, baseCenter.dy + 6);
    basePath.quadraticBezierTo(
      baseCenter.dx - 100,
      baseCenter.dy - 10,
      baseCenter.dx - 15,
      baseCenter.dy - 40,
    );
    basePath.quadraticBezierTo(
      baseCenter.dx,
      baseCenter.dy - 50,
      baseCenter.dx + 50,
      baseCenter.dy - 15,
    );
    basePath.quadraticBezierTo(
      baseCenter.dx + 100,
      baseCenter.dy - 10,
      baseCenter.dx + 105,
      baseCenter.dy + 20,
    );
    basePath.lineTo(baseCenter.dx + 100, baseCenter.dy + 100);
    basePath.lineTo(baseCenter.dx - 75, baseCenter.dy + 100);
    basePath.close();

    // Base shadow
    final baseShadowPaint = Paint()
      ..color = primaryColor.withOpacity(0.2)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 100);
    canvas.drawPath(basePath, baseShadowPaint);

    canvas.save();

    final rect2 = Rect.fromCircle(center: center, radius: radius);

    // --- BOXFIT.COVER math ---
    final imageSize2 = Size(
      standImage.width.toDouble(),
      standImage.height.toDouble(),
    );

    final scale2 = math.max(
      rect2.width / imageSize.width,
      rect2.height / imageSize.height,
    );

    final dx2 = rect.left - (imageSize2.width * scale2 - rect2.width) / 2;
    final dy2 = rect.top + 80 - (imageSize2.height * scale2 - rect2.height) / 2;

    final shader2 = ImageShader(
      standImage,
      TileMode.clamp,
      TileMode.clamp,
      (Matrix4.identity()
        ..translate(dx2, dy2)
        ..scale(scale2, scale2))
          .storage,
    );

    final globePaint2 = Paint()..shader = shader2;
    canvas.drawPath(basePath, globePaint2);
    canvas.restore();

    // Base highlight
    final baseHighlightPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.center,
        colors: [Colors.white.withOpacity(0.4), Colors.transparent],
      ).createShader(basePath.getBounds())
      ..blendMode = BlendMode.overlay;
    canvas.drawPath(basePath, baseHighlightPaint);

    // 🎨 Decorative details on base
    final decorPaint = Paint()
      ..color = litePurpleTextColor
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Small decorative circles on base
    for (int i = 0; i < 3; i++) {
      final angle = (i * math.pi / 4) - math.pi / 4;
      final decorX = baseCenter.dx + 50 * math.cos(angle);
      final decorY = baseCenter.dy - 5;
      canvas.drawCircle(
        Offset(decorX, decorY),
        3,
        decorPaint..style = PaintingStyle.fill,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CrystalBallPainter oldDelegate) =>
      oldDelegate.shineProgress != shineProgress ||
          oldDelegate.globeImage != globeImage;
}