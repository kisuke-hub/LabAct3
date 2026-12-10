import 'package:flutter/material.dart';
import '../constants.dart';

// LAB 3A, ENHANCEMENT 1: one reusable image widget for the whole app.
// It accepts an ASSET path ('assets/images/x.jpg') OR a NETWORK link
// ('https://...'), and it has a FALLBACK when the value is empty, null,
// missing, or the network image fails to load.
// Screens only pass a String, so they never repeat this logic (DRY).

bool _isNetwork(String s) => s.startsWith('http://') || s.startsWith('https://');

class AppImage extends StatelessWidget {
  const AppImage({
    super.key,
    required this.source,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.fallback,
  });

  final String? source; // asset path, network link, empty, or null
  final double? width;
  final double? height;
  final BoxFit fit;
  final Alignment alignment;
  final Widget? fallback; // shown instead of the image when it can't show

  @override
  Widget build(BuildContext context) {
    // Default fallback: a soft grey box with an image icon.
    final Widget fb = fallback ??
        Container(
          width: width,
          height: height,
          color: AppColors.lightGrey,
          alignment: Alignment.center,
          child: const Icon(Icons.image_outlined, color: AppColors.grey),
        );

    final String src = source?.trim() ?? '';

    // Empty or null value -> fallback (no crash, no blank space).
    if (src.isEmpty) return fb;

    // Network image: show a spinner while loading, fallback on error.
    if (_isNetwork(src)) {
      return Image.network(
        src,
        width: width,
        height: height,
        fit: fit,
        alignment: alignment,
        errorBuilder: (context, error, stackTrace) => fb,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return Container(
            width: width,
            height: height,
            color: AppColors.lightGrey,
            alignment: Alignment.center,
            child: const SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        },
      );
    }

    // Otherwise treat it as an asset. A missing file -> fallback.
    return Image.asset(
      src,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      errorBuilder: (context, error, stackTrace) => fb,
    );
  }
}

// A round profile picture built on AppImage. Empty or broken values show
// a grey circle with a person icon.
class AppAvatar extends StatelessWidget {
  const AppAvatar({
    super.key,
    required this.source,
    required this.radius,
    this.alignment = Alignment.center,
  });

  final String? source;
  final double radius;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: SizedBox(
        width: radius * 2,
        height: radius * 2,
        child: AppImage(
          source: source,
          width: radius * 2,
          height: radius * 2,
          alignment: alignment,
          fallback: Container(
            color: AppColors.lightGrey,
            alignment: Alignment.center,
            child: Icon(Icons.person, size: radius * 1.2, color: AppColors.grey),
          ),
        ),
      ),
    );
  }
}
