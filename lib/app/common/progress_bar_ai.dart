import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';


class ProgressBarAi extends StatelessWidget {
  final bool inAsyncCall;
  final bool wantText;
  final double opacity;
  final Color color;
  final Widget? progressIndicator;
  final String? textValue;
  final Offset? offset;
  final bool dismissible;
  final Widget child;
  final double blur;

  const ProgressBarAi({
    super.key,
    required this.inAsyncCall,
    this.wantText = false,
    this.opacity = .3,
    this.color = Colors.black,
    this.progressIndicator,
    this.textValue,
    this.offset,
    this.dismissible = false,
    required this.child,
    this.blur = 10.0,
  });

  @override
  Widget build(BuildContext context) {
    if (!inAsyncCall) return child;

    final Widget loader =
        progressIndicator ??
        const CupertinoActivityIndicator(radius: 20.0, color: Colors.white);

    return Stack(
      children: [
        // Background content
        child,

        // Frosted glass overlay
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: Opacity(
            opacity: opacity,
            child: ModalBarrier(dismissible: dismissible, color: color),
          ),
        ),

        // Glass tile-style loader card
        Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20.px),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                padding: EdgeInsets.symmetric(
                  vertical: 25.px,
                  horizontal: 30.px,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20.px),
                  border: Border.all(color: Colors.white.withOpacity(0.2)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    loader,
                    if (wantText) SizedBox(height: 2.h),
                    if (wantText)
                      Text(
                        textValue ?? 'Loading, please wait...',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
