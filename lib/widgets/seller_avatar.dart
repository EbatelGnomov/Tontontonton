import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class SellerAvatar extends StatelessWidget {
  const SellerAvatar({
    super.key,
    required this.initials,
    required this.backgroundColor,
    this.size = 28,
  });

  final String initials;
  final Color backgroundColor;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Text(
        initials,
        style: TextStyle(
          fontSize: size * 0.38,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          height: 1,
        ),
      ),
    );
  }
}
