import 'package:flutter/material.dart';

import '../models/p2p_offer.dart';
import '../theme/app_theme.dart';
import 'app_button.dart';
import 'seller_avatar.dart';

class OfferCard extends StatelessWidget {
  const OfferCard({
    super.key,
    required this.offer,
    required this.onAction,
    required this.onShare,
  });

  final P2pOffer offer;
  final VoidCallback onAction;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    final actionLabel = offer.side == MarketSide.sell ? 'Sell' : 'Buy';

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(offer.formattedPrice, style: AppText.price),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Price for 1 ${offer.quoteCurrency}',
                      style: AppText.caption,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              AppIconAction(
                icon: Icons.share_outlined,
                tooltip: 'Share offer',
                onPressed: onShare,
              ),
              const SizedBox(width: AppSpacing.sm),
              AppButton(
                label: actionLabel,
                height: 36,
                horizontalPadding: AppSpacing.xl,
                onPressed: onAction,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          const Divider(),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              SellerAvatar(
                initials: offer.sellerInitials,
                backgroundColor: offer.avatarColor,
                size: 28,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        offer.sellerName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    if (offer.isVerified) ...[
                      const SizedBox(width: AppSpacing.xs),
                      const Icon(
                        Icons.verified_outlined,
                        size: 15,
                        color: AppColors.accent,
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                'Orders: ${offer.transactionsCount}',
                style: AppText.caption,
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                '${offer.completionRate}%',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.accent,
                  fontFeatures: AppText.tabular,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _MetaRow(label: 'Available', value: offer.formattedAvailable),
          const SizedBox(height: AppSpacing.xs),
          _MetaRow(label: 'Limits', value: offer.formattedLimits),
          const SizedBox(height: AppSpacing.xs),
          _MetaRow(label: 'Payment', value: offer.formattedPayments),
        ],
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 76,
          child: Text(label, style: AppText.caption),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            value,
            style: AppText.metaValue,
          ),
        ),
      ],
    );
  }
}
