import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import '../constants/app_assets.dart';
import '../widgets/wallet_card.dart';
import '../widgets/promotional_banner.dart';
import '../widgets/service_grid.dart';
import '../widgets/support_buttons.dart';
import '../widgets/section_header.dart';
import '../utils/app_helpers.dart';
import 'prepaid_screen.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback? onReferralBannerTap;

  const HomeScreen({
    super.key,
    this.onReferralBannerTap,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Top Header: Clean Pure White Background with DiziFin Branding
              _buildTopHeader(context),

              const SizedBox(height: 12),

              // 2. Promotional Hero Banner Carousel (Teal / Brand Banners)
              const PromotionalBannerCarousel(),

              const SizedBox(height: 18),

              // 3. Recharge & Bill Payment Section Header
              const SectionHeader(
                title: 'Recharge & Bill Payment',
                iconPath: AppAssets.electricityIcon,
              ),

              const SizedBox(height: 14),

              // 4. Service Grid with subtle light teal containers
              ServiceGrid(
                itemBackgroundColor: AppColors.iconContainerBg,
                itemBorderColor: AppColors.border,
                onServiceSelected: (service) {
                  if (service == 'Prepaid') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PrepaidScreen(),
                      ),
                    );
                  } else {
                    AppHelpers.showFeatureSnackBar(context, service);
                  }
                },
              ),

              const SizedBox(height: 18),

              // 5. WhatsApp Us and Call Support Buttons
              SupportButtons(
                backgroundColor: AppColors.lightBackground,
                borderColor: AppColors.border,
                textColor: AppColors.primaryText,
                callIconColor: AppColors.primary,
                onWhatsAppTap: () => AppHelpers.showFeatureSnackBar(
                  context,
                  'WhatsApp Support',
                ),
                onCallTap: () => AppHelpers.showFeatureSnackBar(
                  context,
                  'Call Support',
                ),
              ),

              const SizedBox(height: 20),

              // 6. Promotional Advertisement Banner (Jio / Special Offers)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: InkWell(
                    onTap: () => AppHelpers.showFeatureSnackBar(
                      context,
                      'Special Promotional Offer',
                    ),
                    child: Image.asset(
                      AppAssets.promotionalBanner,
                      width: double.infinity,
                      height: 145,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // 7. Company Information Footer (DiziFin Branding)
              _buildCompanyInformationFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left: Circular Logo + Greeting & Location
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.lightBackground,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.border, width: 1.2),
                ),
                padding: const EdgeInsets.all(4),
                child: ClipOval(
                  child: Image.asset(
                    AppAssets.appLogo,
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Greeting & Location
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Hi, User 👋',
                    style: TextStyle(
                      color: AppColors.primaryText,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppAssets.locationIcon,
                        width: 13,
                        height: 13,
                        colorFilter: const ColorFilter.mode(
                          AppColors.secondaryText,
                          BlendMode.srcIn,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        'Meerut, UP',
                        style: TextStyle(
                          color: AppColors.secondaryText,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          // Right: Wallet Section using consistent WalletCard
          WalletCard(
            balance: '₹0',
            onTap: () => AppHelpers.showFeatureSnackBar(context, 'Wallet Balance: ₹0'),
          ),
        ],
      ),
    );
  }

  Widget _buildCompanyInformationFooter() {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Left Section: Blue shield icon with green checkmark inside
          SvgPicture.asset(
            AppAssets.shieldCheck,
            width: 38,
            height: 38,
          ),

          // Thin vertical divider
          Container(
            height: 34,
            width: 1.2,
            margin: const EdgeInsets.symmetric(horizontal: 12),
            color: const Color(0xFF93C5FD).withValues(alpha: 0.6),
          ),

          // Middle Section: DiziFin branding (completely removed Kashishindia & CIN)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text(
                  'DiziFin',
                  style: TextStyle(
                    color: AppColors.primaryText,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Fast, Secure & Reliable Digital Payments',
                  style: TextStyle(
                    color: AppColors.secondaryText,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // Right Section: Blue line-art city/building skyline illustration
          Image.asset(
            AppAssets.companyBuilding,
            height: 48,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}
