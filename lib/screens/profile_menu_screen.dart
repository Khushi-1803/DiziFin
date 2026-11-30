import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';

import '../constants/app_colors.dart';
import '../constants/app_assets.dart';
import '../utils/app_helpers.dart';
import 'about_us_screen.dart';
import 'privacy_policy_screen.dart';
import 'return_refund_policy_screen.dart';
import 'terms_conditions_screen.dart';
import 'faq_screen.dart';
import 'help_support_screen.dart';
import 'margin_surcharge_screen.dart';
import '../widgets/feedback_dialog.dart';
import '../widgets/reset_mpin_bottom_sheet.dart';

class ProfileMenuScreen extends StatefulWidget {
  final VoidCallback? onBackTap;
  final Function(int navIndex)? onNavigateToTab;

  const ProfileMenuScreen({super.key, this.onBackTap, this.onNavigateToTab});

  @override
  State<ProfileMenuScreen> createState() => _ProfileMenuScreenState();
}

class _ProfileMenuScreenState extends State<ProfileMenuScreen> {
  static const String _officialWebsiteUrl = 'https://dizipay.in/';
  bool _isMpinEnabled = false;
  bool _isActionInProgress = false;

  Future<void> _navigateSafely(Future<void> Function() action) async {
    if (_isActionInProgress) return;
    _isActionInProgress = true;
    try {
      await action();
    } finally {
      _isActionInProgress = false;
    }
  }

  Future<void> _openHelpSupport() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const HelpSupportScreen()),
    );
  }

  Future<void> _openResetMpinSheet() async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const ResetMpinBottomSheet(),
    );
  }

  Future<void> _openCommissionRates() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const MarginSurchargeScreen()),
    );
  }

  Future<void> _openOfficialWebsite() async {
    final Uri websiteUri = Uri.parse(_officialWebsiteUrl);
    try {
      bool launched = await launchUrl(
        websiteUri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched) {
        launched = await launchUrl(
          websiteUri,
          mode: LaunchMode.platformDefault,
        );
      }
      if (!launched && mounted) {
        _showWebsiteError();
      }
    } catch (_) {
      if (mounted) {
        _showWebsiteError();
      }
    }
  }

  void _showWebsiteError() {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(
          'Unable to open $_officialWebsiteUrl. Please try again later.',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
        backgroundColor: AppColors.primary,
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  final List<Map<String, dynamic>> _menuItems = [
    {'title': 'About Us', 'icon': AppAssets.aboutIcon},
    {'title': 'FAQs', 'icon': AppAssets.faqIcon},
    {
      'title': 'Return, Refund & Cancellation Policy',
      'icon': AppAssets.termsIcon,
    },
    {'title': 'Privacy Policy', 'icon': AppAssets.privacyIcon},
    {'title': 'Terms & Conditions', 'icon': AppAssets.termsIcon},
    {'title': 'Notifications', 'icon': AppAssets.notificationIcon},
    {'title': 'Feedback', 'icon': AppAssets.feedbackIcon},
  ];

  void _handleMenuItemTap(String title) {
    switch (title) {
      case 'About Us':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AboutUsScreen()),
        );
        break;
      case 'FAQs':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const FaqScreen()),
        );
        break;
      case 'Privacy Policy':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const PrivacyPolicyScreen()),
        );
        break;
      case 'Return, Refund & Cancellation Policy':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const ReturnRefundPolicyScreen(),
          ),
        );
        break;
      case 'Terms & Conditions':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const TermsConditionsScreen(),
          ),
        );
        break;
      case 'Feedback':
        showDialog(
          context: context,
          barrierColor: Colors.black.withValues(alpha: 0.5),
          builder: (context) => const FeedbackDialog(),
        );
        break;
      default:
        AppHelpers.showFeatureSnackBar(context, title);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User Profile Card
              _buildUserProfileCard(),

              const SizedBox(height: 16),

              // Quick Actions (Help, Reset PIN, Commission, Website)
              _buildQuickActions(),

              const SizedBox(height: 20),

              // Menu Section Header
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  'Menu',
                  style: TextStyle(
                    color: AppColors.primaryText,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Payment Mode Setting (MPIN / OFF)
              _buildPaymentModeSetting(),

              const SizedBox(height: 14),

              // Menu Options List
              _buildMenuList(),

              const SizedBox(height: 20),

              // Logout Row
              _buildLogoutButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserProfileCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.lightBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border, width: 1.2),
        ),
        child: Row(
          children: [
            Image.asset(
              AppAssets.appLogo,
              width: 58,
              height: 58,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'User',
                    style: TextStyle(
                      color: AppColors.primaryText,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '8967532467',
                    style: TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          color: AppColors.success,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check,
                          color: Colors.white,
                          size: 10,
                        ),
                      ),
                      const SizedBox(width: 5),
                      const Text(
                        '(Verified)',
                        style: TextStyle(
                          color: AppColors.success,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildQuickActionItem(
              iconPath: AppAssets.supportIcon,
              title: 'Help',
              onTap: () => _navigateSafely(_openHelpSupport),
            ),
            _buildQuickActionItem(
              iconPath: AppAssets.resetPinIcon,
              title: 'Reset PIN',
              onTap: () => _navigateSafely(_openResetMpinSheet),
            ),
            _buildQuickActionItem(
              iconPath: AppAssets.commissionIcon,
              title: 'Commission',
              onTap: () => _navigateSafely(_openCommissionRates),
            ),
            _buildQuickActionItem(
              iconPath: AppAssets.websiteIcon,
              title: 'Website',
              onTap: () => _navigateSafely(_openOfficialWebsite),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionItem({
    required String iconPath,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              iconPath,
              width: 22,
              height: 22,
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentModeSetting() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.lightBackground,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border, width: 1.2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Payment Mode Setting',
              style: TextStyle(
                color: AppColors.primaryText,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border, width: 1),
              ),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      setState(() {
                        _isMpinEnabled = true;
                      });
                      AppHelpers.showFeatureSnackBar(
                        context,
                        'MPIN mode enabled',
                      );
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: _isMpinEnabled
                            ? AppColors.primary
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.dialpad_rounded,
                            size: 14,
                            color: _isMpinEnabled
                                ? Colors.white
                                : AppColors.secondaryText,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'MPIN',
                            style: TextStyle(
                              color: _isMpinEnabled
                                  ? Colors.white
                                  : AppColors.secondaryText,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      setState(() {
                        _isMpinEnabled = false;
                      });
                      AppHelpers.showFeatureSnackBar(
                        context,
                        'MPIN mode disabled',
                      );
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: !_isMpinEnabled
                            ? AppColors.primary
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.check_circle_rounded,
                            size: 14,
                            color: !_isMpinEnabled
                                ? Colors.white
                                : AppColors.secondaryText,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'OFF',
                            style: TextStyle(
                              color: !_isMpinEnabled
                                  ? Colors.white
                                  : AppColors.secondaryText,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border, width: 1.2),
        ),
        child: ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _menuItems.length,
          separatorBuilder: (_, _) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final item = _menuItems[index];
            final String title = item['title'] as String;
            return InkWell(
              onTap: () => _handleMenuItemTap(title),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 14.0,
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      item['icon'],
                      width: 18,
                      height: 18,
                      colorFilter: const ColorFilter.mode(
                        AppColors.primary,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        item['title'],
                        style: const TextStyle(
                          color: AppColors.primaryText,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right_rounded,
                      color: AppColors.secondaryText,
                      size: 20,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLogoutButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: InkWell(
        onTap: () => AppHelpers.showFeatureSnackBar(context, 'Logout action'),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 8.0),
          child: Row(
            children: [
              SvgPicture.asset(
                AppAssets.logoutIcon,
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(
                  AppColors.error,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'Logout',
                style: TextStyle(
                  color: AppColors.error,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
