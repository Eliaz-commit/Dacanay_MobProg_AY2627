import 'package:flutter/material.dart';

import '../constants.dart';

/// Displays either a bundled asset or a network image, with a visible fallback.
class MediaImage extends StatelessWidget {
  const MediaImage({
    super.key,
    this.source,
    this.fit = BoxFit.cover,
    this.fallbackIcon = Icons.image_outlined,
    this.fallbackLabel,
  });

  final String? source;
  final BoxFit fit;
  final IconData fallbackIcon;
  final String? fallbackLabel;

  @override
  Widget build(BuildContext context) {
    final value = source?.trim() ?? '';
    final fallback = ColoredBox(
      color: FB_TEXT_COLOR_WHITE,
      child: Center(
        child: fallbackLabel == null
            ? Icon(fallbackIcon, color: FB_DARK_PRIMARY)
            : Text(
                fallbackLabel!,
                style: const TextStyle(
                  color: FB_DARK_PRIMARY,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );

    if (value.isEmpty) return fallback;

    final image = value.startsWith('http://') || value.startsWith('https://')
        ? Image.network(value, fit: fit, errorBuilder: (_, _, _) => fallback)
        : Image.asset(value, fit: fit, errorBuilder: (_, _, _) => fallback);
    return SizedBox.expand(child: image);
  }
}
