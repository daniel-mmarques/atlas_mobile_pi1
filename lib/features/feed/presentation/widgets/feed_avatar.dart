import 'package:atlas_mobile_pi1/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class FeedAvatar extends StatelessWidget {
  const FeedAvatar({
    super.key,
    required this.photoUrl,
    required this.label,
    this.radius = 25,
  });

  final String photoUrl;
  final String label;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final trimmed = photoUrl.trim();
    final initialSource = label.replaceFirst('@', '').trim();
    final initial = initialSource.isNotEmpty ? initialSource[0].toUpperCase() : '?';
    final size = (radius * 2).round();

    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColors.accentOf(context),
      backgroundImage: trimmed.isNotEmpty
          ? ResizeImage(
              NetworkImage(trimmed),
              width: size * 2,
              height: size * 2,
            )
          : null,
      child: trimmed.isEmpty
          ? Text(
              initial,
              style: TextStyle(color: AppColors.onAccentOf(context)),
            )
          : null,
    );
  }
}
