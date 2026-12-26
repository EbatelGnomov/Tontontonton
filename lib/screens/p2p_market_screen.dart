import 'package:flutter/material.dart';

import '../data/mock_offers.dart';
import '../models/p2p_offer.dart';
import '../theme/app_theme.dart';
import '../widgets/filter_chip_card.dart';
import '../widgets/market_tabs.dart';
import '../widgets/offer_card.dart';
import '../widgets/verification_banner.dart';
import 'send_screen.dart';

class P2pMarketScreen extends StatefulWidget {
  const P2pMarketScreen({super.key});

  @override
  State<P2pMarketScreen> createState() => _P2pMarketScreenState();
}

class _P2pMarketScreenState extends State<P2pMarketScreen> {
  MarketSide _selectedTab = MarketSide.buy;
  String _selectedPayment = paymentFilterOptions.first;
  String _selectedVerification = verificationFilterOptions.first;
  String _selectedCurrency = currencyFilterOptions.first;
  String _selectedCrypto = cryptoFilterOptions.first;

  List<P2pOffer> get _filteredOffers {
    if (_selectedTab == MarketSide.myAds) {
      return const [];
    }

    return mockOffers.where((offer) {
      if (offer.side != _selectedTab) {
        return false;
      }
      if (_selectedPayment != 'All' &&
          !offer.paymentMethods.contains(_selectedPayment)) {
        return false;
      }
      if (_selectedVerification == 'Verified' && !offer.isVerified) {
        return false;
      }
      return true;
    }).toList();
  }

  void _resetFilters() {
    setState(() {
      _selectedPayment = 'All';
      _selectedVerification = 'All';
      _selectedCurrency = 'TON';
      _selectedCrypto = 'USDT';
    });
  }

  void _openOffer(P2pOffer offer) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SendScreen(offer: offer),
      ),
    );
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _showVerificationDialog() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.card),
          ),
          title: const Text(
            'Account verification',
            style: AppText.screenTitle,
          ),
          content: const Text(
            'Verified accounts receive purchased funds immediately without the 60-minute hold.',
            style: AppText.bodySecondary,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final offers = _filteredOffers;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: 'Back',
          onPressed: () => _showSnack('Already on the start screen'),
        ),
        title: const Text('P2P Market'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert_rounded),
            color: AppColors.surface,
            onSelected: (value) {
              if (value == 'reset') {
                _resetFilters();
              } else {
                _showSnack('Offers updated');
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem<String>(
                value: 'refresh',
                child: Text('Refresh offers'),
              ),
              PopupMenuItem<String>(
                value: 'reset',
                child: Text('Reset filters'),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            MarketTabs(
              selected: _selectedTab,
              onChanged: (side) => setState(() => _selectedTab = side),
            ),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: ListView(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    children: [
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            FilterChipCard(
                              label: 'Payment',
                              value: _selectedPayment,
                              options: paymentFilterOptions,
                              onChanged: (value) =>
                                  setState(() => _selectedPayment = value),
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            FilterChipCard(
                              label: 'Verification',
                              value: _selectedVerification,
                              options: verificationFilterOptions,
                              onChanged: (value) => setState(
                                () => _selectedVerification = value,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            FilterChipCard(
                              label: 'Currency',
                              value: _selectedCurrency,
                              options: currencyFilterOptions,
                              assetSymbol: _selectedCurrency,
                              onChanged: (value) =>
                                  setState(() => _selectedCurrency = value),
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            FilterChipCard(
                              label: 'Crypto',
                              value: _selectedCrypto,
                              options: cryptoFilterOptions,
                              assetSymbol: _selectedCrypto,
                              onChanged: (value) =>
                                  setState(() => _selectedCrypto = value),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      VerificationBanner(onVerifyTap: _showVerificationDialog),
                      const SizedBox(height: AppSpacing.lg),
                      if (offers.isEmpty)
                        _EmptyOffersState(
                          isMyAds: _selectedTab == MarketSide.myAds,
                          onReset: _resetFilters,
                        )
                      else
                        for (int i = 0; i < offers.length; i++) ...[
                          OfferCard(
                            offer: offers[i],
                            onAction: () => _openOffer(offers[i]),
                            onShare: () => _showSnack(
                              'Link copied for ${offers[i].sellerName}',
                            ),
                          ),
                          if (i < offers.length - 1)
                            const SizedBox(height: AppSpacing.md),
                        ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyOffersState extends StatelessWidget {
  const _EmptyOffersState({
    required this.isMyAds,
    required this.onReset,
  });

  final bool isMyAds;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xxl),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Icon(
            isMyAds ? Icons.article_outlined : Icons.filter_list_off_rounded,
            size: 28,
            color: AppColors.textMuted,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            isMyAds ? 'No active ads yet' : 'No matching offers',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            isMyAds
                ? 'Your published P2P ads will appear here.'
                : 'Try adjusting the payment or verification filter.',
            textAlign: TextAlign.center,
            style: AppText.bodySecondary,
          ),
          if (!isMyAds) ...[
            const SizedBox(height: AppSpacing.md),
            TextButton(
              onPressed: onReset,
              style: TextButton.styleFrom(foregroundColor: AppColors.accent),
              child: const Text('Reset filters'),
            ),
          ],
        ],
      ),
    );
  }
}
