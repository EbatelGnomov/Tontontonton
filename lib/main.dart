import 'package:flutter/material.dart';

import 'screens/p2p_market_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const P2pMarketApp());
}

class P2pMarketApp extends StatelessWidget {
  const P2pMarketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'P2P Market',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const P2pMarketScreen(),
    );
  }
}
