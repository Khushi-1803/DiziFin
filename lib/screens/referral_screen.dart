import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import '../constants/app_assets.dart';
import '../widgets/wallet_card.dart';
import '../widgets/partner_card.dart';
import '../utils/app_helpers.dart';

class ReferralScreen extends StatelessWidget {
  const ReferralScreen({super.key});

  static const List<Map<String, dynamic>> brandCommissions = [
    {
      'name': "Domino's",
      'rate': '7.0%',
      'color': Color(0xFF006491),
      'iconText': '🍕',
    },
    {
      'name': 'Swiggy',
      'rate': '4.0%',
      'color': Color(0xFFFC8019),
      'iconText': '🍔',
    },
    {
      'name': 'Zomato',
      'rate': '4.0%',
      'color': Color(0xFFE23744),
      'iconText': '🍷',
    },
    {
      'name': 'Myntra',
      'rate': '3.5%',
      'color': Color(0xFFFF3F6C),
      'iconText': '👗',
    },
    {
      'name': 'Sony LIV',
      'rate': '34%',
      'color': Color(0xFF003087),
      'iconText': '📺',
    },
  ];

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
              // Header
              _buildHeader(context),

              const SizedBox(height: 14),

              // Partner Commission Horizontally Scrollable Row
              _buildBrandCommissionSection(),

              const SizedBox(height: 20),

              // Referral Card
              _buildReferralCard(context),

              const SizedBox(height: 24),

              // Company Branding Section
              _buildCompanyBrandingSection(),

              const SizedBox(height: 20),

              // Official Partners Header & Grid
              _buildOfficialPartnersSection(context),

              const SizedBox(height: 20),

              // Company Information Card
              _buildCompanyInfoCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                AppAssets.logo,
                height: 28,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 6),
              const Text(
                'Hi, Mayank',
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
          WalletCard(
            balance: '₹0',
            onTap: () => AppHelpers.showFeatureSnackBar(context, 'Wallet Balance'),
          ),
        ],
      ),
    );
  }

  Widget _buildBrandCommissionSection() {
    return SizedBox(
      height: 90,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: brandCommissions.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final item = brandCommissions[index];
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: (item['color'] as Color).withValues(alpha: 0.08),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: (item['color'] as Color).withValues(alpha: 0.3),
                    width: 1.5,
                  ),
                ),
                child: Center(
                  child: Text(
                    item['iconText'] as String,
                    style: const TextStyle(fontSize: 22),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                item['name'] as String,
                style: const TextStyle(
                  color: AppColors.primaryText,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                item['rate'] as String,
                style: const TextStyle(
                  color: AppColors.success,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildReferralCard(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.lightBackground,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.border, width: 1.5),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Refer Friends.\nEarn More.',
                    style: TextStyle(
                      color: AppColors.primaryText,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Earn ₹10 to Unlimited when you refer your friends and family.',
                    style: TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 12,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 14),
                  ElevatedButton(
                    onPressed: () => AppHelpers.showFeatureSnackBar(context, 'Referral Program Started'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Start Now',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(width: 6),
                        Icon(Icons.arrow_forward_rounded, size: 16),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: Image.asset(
                AppAssets.referralIllustration,
                fit: BoxFit.contain,
                height: 110,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompanyBrandingSection() {
    return Center(
      child: Column(
        children: [
          Image.asset(
            AppAssets.logo,
            height: 38,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 6),
          const Text(
            'Fast • Secure • Reliable',
            style: TextStyle(
              color: AppColors.secondaryText,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOfficialPartnersSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Text(
              'Our Official Partners',
              style: TextStyle(
                color: AppColors.primaryText,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: PartnerCard(imagePath: AppAssets.bharatConnect),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: PartnerCard(imagePath: AppAssets.cashfree),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: PartnerCard(imagePath: AppAssets.razorpay),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: PartnerCard(imagePath: AppAssets.mobikwik),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCompanyInfoCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.lightBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border, width: 1.2),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset(
                AppAssets.privacyIcon,
                width: 22,
                height: 22,
                colorFilter: const ColorFilter.mode(AppColors.primary, BlendMode.srcIn),
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Dizipay Innovations\nPrivate Limited',
                    style: TextStyle(
                      color: AppColors.primaryText,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      height: 1.25,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'CIN: U47912UP2022PTC168971',
                    style: TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Image.asset(
              AppAssets.companyBuilding,
              height: 45,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}
