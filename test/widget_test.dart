import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:p2p_market_ton/main.dart';

void main() {
  testWidgets('Navigates from P2P Market offer to Send screen with offer data',
      (WidgetTester tester) async {
    await tester.pumpWidget(const P2pMarketApp());
    await tester.pumpAndSettle();

    expect(find.text('P2P Market'), findsOneWidget);
    expect(find.text('0.30 TON'), findsOneWidget);
    expect(find.text('Elena Rostova'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Buy').first);
    await tester.pumpAndSettle();

    expect(find.text('Send'), findsWidgets);
    expect(find.text('Elena Rostova'), findsOneWidget);
    expect(find.text('0.30 TON per 1 USDT'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Send'));
    await tester.pumpAndSettle();

    expect(find.text('P2P Market'), findsOneWidget);
  });
}
