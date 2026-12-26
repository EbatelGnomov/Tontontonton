import 'package:flutter/material.dart';

import '../models/p2p_offer.dart';

const double mockWalletBalanceTon = 10.0;
const double mockTonToRubRate = 1235.0;

const List<String> paymentFilterOptions = [
  'All',
  'Alfa',
  'Tinkoff',
  'Sberbank',
];

const List<String> verificationFilterOptions = [
  'All',
  'Verified',
];

const List<String> currencyFilterOptions = [
  'TON',
];

const List<String> cryptoFilterOptions = [
  'USDT',
];

const List<P2pOffer> mockOffers = [
  P2pOffer(
    id: 'offer-1',
    side: MarketSide.buy,
    priceTon: 0.30,
    baseCurrency: 'TON',
    quoteCurrency: 'USDT',
    sellerName: 'Elena Rostova',
    sellerInitials: 'ER',
    avatarColor: Color(0xFFDCE8F7),
    transactionsCount: 2,
    completionRate: 100,
    availableUsdt: 209.95,
    minLimitTon: 1,
    maxLimitTon: 50.00,
    paymentMethods: ['Alfa', 'Tinkoff', 'Sberbank'],
    isVerified: true,
  ),
  P2pOffer(
    id: 'offer-2',
    side: MarketSide.buy,
    priceTon: 0.33,
    baseCurrency: 'TON',
    quoteCurrency: 'USDT',
    sellerName: 'Alex Morgan',
    sellerInitials: 'AM',
    avatarColor: Color(0xFFE0EFE8),
    transactionsCount: 12,
    completionRate: 100,
    availableUsdt: 300.00,
    minLimitTon: 1,
    maxLimitTon: 50.00,
    paymentMethods: ['Alfa', 'Tinkoff', 'Sberbank'],
    isVerified: true,
  ),
  P2pOffer(
    id: 'offer-3',
    side: MarketSide.buy,
    priceTon: 0.34,
    baseCurrency: 'TON',
    quoteCurrency: 'USDT',
    sellerName: 'Dmitriy Sokolov',
    sellerInitials: 'DS',
    avatarColor: Color(0xFFE9E6F2),
    transactionsCount: 27,
    completionRate: 98,
    availableUsdt: 540.00,
    minLimitTon: 5,
    maxLimitTon: 120.00,
    paymentMethods: ['Tinkoff', 'Sberbank'],
    isVerified: false,
  ),
  P2pOffer(
    id: 'offer-4',
    side: MarketSide.sell,
    priceTon: 0.29,
    baseCurrency: 'TON',
    quoteCurrency: 'USDT',
    sellerName: 'Maxim Volkov',
    sellerInitials: 'MV',
    avatarColor: Color(0xFFF3EAE0),
    transactionsCount: 19,
    completionRate: 99,
    availableUsdt: 410.50,
    minLimitTon: 2,
    maxLimitTon: 80.00,
    paymentMethods: ['Alfa', 'Sberbank'],
    isVerified: true,
  ),
  P2pOffer(
    id: 'offer-5',
    side: MarketSide.sell,
    priceTon: 0.31,
    baseCurrency: 'TON',
    quoteCurrency: 'USDT',
    sellerName: 'Anna Petrova',
    sellerInitials: 'AP',
    avatarColor: Color(0xFFE6EDF5),
    transactionsCount: 8,
    completionRate: 100,
    availableUsdt: 150.00,
    minLimitTon: 1,
    maxLimitTon: 40.00,
    paymentMethods: ['Tinkoff'],
    isVerified: true,
  ),
];
