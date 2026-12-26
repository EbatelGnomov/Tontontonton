import 'package:flutter/material.dart';

import '../models/p2p_offer.dart';
import '../theme/app_theme.dart';

class MarketTabs extends StatelessWidget {
  const MarketTabs({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final MarketSide selected;
  final ValueChanged<MarketSide> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(
          bottom: BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Row(
            children: [
              _TabItem(
                label: 'Buy',
                isSelected: selected == MarketSide.buy,
                onTap: () => onChanged(MarketSide.buy),
              ),
              _TabItem(
                label: 'Sell',
                isSelected: selected == MarketSide.sell,
                onTap: () => onChanged(MarketSide.sell),
              ),
              _TabItem(
                label: 'My ads',
                isSelected: selected == MarketSide.myAds,
                onTap: () => onChanged(MarketSide.myAds),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  const _TabItem({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isSelected ? AppColors.accent : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              color: isSelected ? AppColors.accent : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
