import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class AssetBadge extends StatelessWidget {
  const AssetBadge({
    super.key,
    required this.symbol,
    this.size = 18,
  });

  final String symbol;
  final double size;

  @override
  Widget build(BuildContext context) {
    final isUsdt = symbol.toUpperCase() == 'USDT';
    final bgColor = isUsdt ? AppColors.usdtSoft : AppColors.accentSoft;
    final fgColor = isUsdt ? AppColors.usdt : AppColors.accent;
    final glyph = isUsdt ? 'T' : '◆';

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle,
        border: Border.all(color: fgColor, width: 1),
      ),
      child: Text(
        glyph,
        style: TextStyle(
          fontSize: size * 0.52,
          fontWeight: FontWeight.w600,
          color: fgColor,
          height: 1,
        ),
      ),
    );
  }
}
