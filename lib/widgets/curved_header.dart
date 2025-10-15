import 'package:flutter/material.dart';
import '../theme.dart';
import '../core/constants.dart';

// The curve is removed, making this a simple rectangular header.
class CurvedHeader extends StatelessWidget {
  final double height;
  final Widget? centerBadge;
  final String? imageUrl;
  final String? imageAsset;

  const CurvedHeader({
    super.key,
    // CHANGED: I've updated the default back to 180 here, but you can choose any value.
    this.height = 180,
    this.centerBadge,
    this.imageAsset,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    // The ClipPath and custom clipper have been removed.
    // The header is now a simple rectangular container (SizedBox)
    // with the specified height.
    return Stack(
      children: [
        SizedBox(
          height: height,
          width: double.infinity,
          child: imageAsset != null
              ? Image.asset(
            // Assumes imageAsset is non-null and valid path
            imageAsset!,
            fit: BoxFit.cover,
          )
              : Image.network(
            // Uses imageUrl or an empty string as a fallback for Image.network
            imageUrl ?? '',
            fit: BoxFit.cover,
          ),
        ),
        // Center logo badge, if provided
        if (centerBadge != null)
          Positioned.fill(
            child: Align(
              alignment: Alignment.center,
              child: centerBadge,
            ),
          ),
      ],
    );
  }
}

// The _BottomCurveClipper class is no longer needed and has been removed.
