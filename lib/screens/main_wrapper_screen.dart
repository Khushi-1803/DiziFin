import 'package:flutter/material.dart';
import '../widgets/bottom_navigation.dart';
import 'home_screen.dart';
import 'referral_screen.dart';
import 'transaction_history_screen.dart';
import 'help_support_screen.dart';
import 'profile_menu_screen.dart';
import 'qr_scanner_screen.dart';

class MainWrapperScreen extends StatefulWidget {
  const MainWrapperScreen({super.key});

  @override
  State<MainWrapperScreen> createState() => _MainWrapperScreenState();
}

class _MainWrapperScreenState extends State<MainWrapperScreen> {
  int _currentIndex = 0;

  void _onBottomNavTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          // Index 0: Home Dashboard
          HomeScreen(
            onReferralBannerTap: () => _onBottomNavTapped(1),
          ),
          // Index 1: Transaction History (or Referral via Tab)
          TransactionHistoryScreen(
            onBackTap: () => _onBottomNavTapped(0),
          ),
          // Index 2: QR Scanner
          QrScannerScreen(
            onBackTap: () => _onBottomNavTapped(0),
          ),
          // Index 3: Help & Support
          HelpSupportScreen(
            onBackTap: () => _onBottomNavTapped(0),
          ),
          // Index 4: Profile & Menu
          ProfileMenuScreen(
            onBackTap: () => _onBottomNavTapped(0),
            onNavigateToTab: _onBottomNavTapped,
          ),
          // Index 5: Referral & Partners screen (accessible via Home or Commission)
          const ReferralScreen(),
        ],
      ),
      bottomNavigationBar: _currentIndex == 2
          ? null // Hide bottom bar during QR Scanner
          : DiziBottomNavigation(
              currentIndex: _currentIndex > 4 ? 4 : _currentIndex,
              onTap: _onBottomNavTapped,
            ),
    );
  }
}
