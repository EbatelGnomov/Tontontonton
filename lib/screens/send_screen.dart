import 'package:flutter/material.dart';

import '../data/mock_offers.dart';
import '../models/p2p_offer.dart';
import '../theme/app_theme.dart';
import '../widgets/app_button.dart';
import '../widgets/asset_badge.dart';
import '../widgets/form_section_card.dart';
import '../widgets/seller_avatar.dart';

class SendScreen extends StatefulWidget {
  const SendScreen({
    super.key,
    required this.offer,
  });

  final P2pOffer offer;

  @override
  State<SendScreen> createState() => _SendScreenState();
}

class _SendScreenState extends State<SendScreen> {
  late final TextEditingController _amountController;
  late final TextEditingController _messageController;
  String _selectedWallet = 'Main wallet';

  @override
  void initState() {
    super.initState();
    final initialAmount = widget.offer.minLimitTon <= 5 &&
            widget.offer.maxLimitTon >= 5
        ? 5.0
        : widget.offer.minLimitTon;
    _amountController = TextEditingController(
      text: _formatCompactNumber(initialAmount),
    );
    _messageController = TextEditingController();
    _amountController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _amountController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  double get _parsedAmount {
    final normalized = _amountController.text.trim().replaceAll(',', '.');
    return double.tryParse(normalized) ?? 0;
  }

  double get _estimatedQuote {
    if (widget.offer.priceTon <= 0 || _parsedAmount <= 0) {
      return 0;
    }
    return _parsedAmount / widget.offer.priceTon;
  }

  String _formatCompactNumber(double value) {
    if (value == value.roundToDouble()) {
      return value.toStringAsFixed(0);
    }
    return value.toStringAsFixed(2);
  }

  String _formatRub(double amount) {
    final parts = amount.toStringAsFixed(2).split('.');
    final whole = parts[0];
    final buffer = StringBuffer();
    for (int i = 0; i < whole.length; i++) {
      final fromEnd = whole.length - i;
      buffer.write(whole[i]);
      if (fromEnd > 1 && fromEnd % 3 == 1) {
        buffer.write(' ');
      }
    }
    return '$buffer.${parts[1]} RUB';
  }

  void _fillMaxAmount() {
    final maxAllowed = widget.offer.maxLimitTon < mockWalletBalanceTon
        ? widget.offer.maxLimitTon
        : mockWalletBalanceTon;
    _amountController.text = _formatCompactNumber(maxAllowed);
    _amountController.selection = TextSelection.fromPosition(
      TextPosition(offset: _amountController.text.length),
    );
  }

  void _submitSend() {
    final amountText = _amountController.text.trim().isEmpty
        ? '0'
        : _amountController.text.trim();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Order sent: $amountText ${widget.offer.baseCurrency} to ${widget.offer.sellerName}',
          ),
        ),
      );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final offer = widget.offer;
    final balanceRub = mockWalletBalanceTon * mockTonToRubRate;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Send'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert_rounded),
            color: AppColors.surface,
            onSelected: (_) => _fillMaxAmount(),
            itemBuilder: (_) => const [
              PopupMenuItem<String>(
                value: 'max',
                child: Text('Use max available'),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        FormSectionCard(
                          label: 'From',
                          trailing: PopupMenuButton<String>(
                            onSelected: (wallet) =>
                                setState(() => _selectedWallet = wallet),
                            color: AppColors.surface,
                            itemBuilder: (_) => const [
                              PopupMenuItem<String>(
                                value: 'Main wallet',
                                child: Text('Main wallet'),
                              ),
                              PopupMenuItem<String>(
                                value: 'Savings wallet',
                                child: Text('Savings wallet'),
                              ),
                            ],
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  _selectedWallet,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.xs),
                                const Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  size: 16,
                                  color: AppColors.textSecondary,
                                ),
                              ],
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${_formatCompactNumber(mockWalletBalanceTon)} ${offer.baseCurrency}',
                                      style: AppText.balance,
                                    ),
                                    const SizedBox(height: AppSpacing.xs),
                                    Text(
                                      _formatRub(balanceRub),
                                      style: AppText.caption,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: AppSpacing.md),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.md,
                                  vertical: AppSpacing.sm,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.surfaceSubtle,
                                  borderRadius:
                                      BorderRadius.circular(AppRadii.pill),
                                  border: Border.all(color: AppColors.border),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    AssetBadge(
                                      symbol: offer.baseCurrency,
                                      size: 18,
                                    ),
                                    const SizedBox(width: AppSpacing.sm),
                                    Text(
                                      offer.baseCurrency,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        FormSectionCard(
                          label: 'Select contact',
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  SellerAvatar(
                                    initials: offer.sellerInitials,
                                    backgroundColor: offer.avatarColor,
                                    size: 36,
                                  ),
                                  const SizedBox(width: AppSpacing.md),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Flexible(
                                              child: Text(
                                                offer.sellerName,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w500,
                                                  color: AppColors.textPrimary,
                                                ),
                                              ),
                                            ),
                                            if (offer.isVerified) ...[
                                              const SizedBox(
                                                width: AppSpacing.xs,
                                              ),
                                              const Icon(
                                                Icons.verified_outlined,
                                                size: 16,
                                                color: AppColors.accent,
                                              ),
                                            ],
                                          ],
                                        ),
                                        const SizedBox(height: AppSpacing.xs),
                                        Text(
                                          '${offer.formattedPrice} per 1 ${offer.quoteCurrency}',
                                          style: AppText.caption,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: AppSpacing.md),
                              const Divider(),
                              const SizedBox(height: AppSpacing.md),
                              Wrap(
                                spacing: AppSpacing.lg,
                                runSpacing: AppSpacing.xs,
                                children: [
                                  Text(
                                    'Orders: ${offer.transactionsCount} (${offer.completionRate}%)',
                                    style: AppText.caption,
                                  ),
                                  Text(
                                    'Limits: ${offer.formattedLimits}',
                                    style: AppText.caption,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        FormSectionCard(
                          label: 'Enter amount',
                          trailing: Text(
                            _estimatedQuote > 0
                                ? '≈ ${_estimatedQuote.toStringAsFixed(2)} ${offer.quoteCurrency}'
                                : '0.00 ${offer.quoteCurrency}',
                            style: AppText.caption,
                          ),
                          child: TextField(
                            controller: _amountController,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                              fontFeatures: AppText.tabular,
                            ),
                            decoration: InputDecoration(
                              isDense: true,
                              hintText: '0',
                              suffixIcon: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    offer.baseCurrency,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.calculate_outlined,
                                      size: 20,
                                      color: AppColors.accent,
                                    ),
                                    tooltip: 'Set max allowed amount',
                                    onPressed: _fillMaxAmount,
                                  ),
                                ],
                              ),
                              border: const UnderlineInputBorder(
                                borderSide: BorderSide(color: AppColors.border),
                              ),
                              enabledBorder: const UnderlineInputBorder(
                                borderSide: BorderSide(color: AppColors.border),
                              ),
                              focusedBorder: const UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: AppColors.accent,
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        FormSectionCard(
                          label: 'Message to recipient',
                          child: TextField(
                            controller: _messageController,
                            textInputAction: TextInputAction.done,
                            style: AppText.body,
                            decoration: const InputDecoration(
                              isDense: true,
                              hintText: 'Optional note for the seller',
                              hintStyle: TextStyle(
                                fontSize: 14,
                                color: AppColors.textMuted,
                              ),
                              border: UnderlineInputBorder(
                                borderSide: BorderSide(color: AppColors.border),
                              ),
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: AppColors.border),
                              ),
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: AppColors.accent,
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: const BoxDecoration(
                    color: AppColors.surface,
                    border: Border(
                      top: BorderSide(color: AppColors.border, width: 1),
                    ),
                  ),
                  child: AppButton(
                    label: 'Send',
                    expand: true,
                    height: 48,
                    onPressed: _submitSend,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
