import 'package:flutter/material.dart';

enum MarketSide { buy, sell, myAds }

class P2pOffer {
  const P2pOffer({
    required this.id,
    required this.side,
    required this.priceTon,
    required this.baseCurrency,
    required this.quoteCurrency,
    required this.sellerName,
    required this.sellerInitials,
    required this.avatarColor,
    required this.transactionsCount,
    required this.completionRate,
    required this.availableUsdt,
    required this.minLimitTon,
    required this.maxLimitTon,
    required this.paymentMethods,
    required this.isVerified,
  });

  final String id;
  final MarketSide side;
  final double priceTon;
  final String baseCurrency;
  final String quoteCurrency;
  final String sellerName;
  final String sellerInitials;
  final Color avatarColor;
  final int transactionsCount;
  final int completionRate;
  final double availableUsdt;
  final double minLimitTon;
  final double maxLimitTon;
  final List<String> paymentMethods;
  final bool isVerified;

  String get formattedPrice => '${priceTon.toStringAsFixed(2)} $baseCurrency';

  String get formattedAvailable =>
      '${availableUsdt.toStringAsFixed(2)} $quoteCurrency';

  String get formattedLimits =>
      '${minLimitTon.toStringAsFixed(0)} - ${maxLimitTon.toStringAsFixed(2)} $baseCurrency';

  String get formattedPayments => paymentMethods.join(', ');
}
