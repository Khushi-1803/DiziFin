import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import '../constants/app_assets.dart';

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: SvgPicture.asset(
            AppAssets.backIcon,
            width: 22,
            height: 22,
            colorFilter: const ColorFilter.mode(
              AppColors.primary,
              BlendMode.srcIn,
            ),
          ),
        ),
        title: const Text(
          'Terms & Conditions',
          style: TextStyle(
            color: AppColors.primaryText,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(
            color: AppColors.border,
            height: 1.0,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildMainTitle('Terms and Conditions'),
              const SizedBox(height: 12),
              _buildParagraph(
                'These Terms and Conditions govern the use of the DiziFin mobile application '
                'and its services. By accessing or using the DiziFin platform, users agree to '
                'comply with the following terms.',
              ),
              const SizedBox(height: 22),

              _buildSectionHeader('1. About the Platform'),
              const SizedBox(height: 10),
              _buildParagraph(
                'DiziFin is a digital platform that provides users with services such as mobile '
                'recharge, DTH recharge, utility bill payments, domestic money transfers and other '
                'supported financial and digital services. Services may be updated or modified '
                'from time to time.',
              ),
              const SizedBox(height: 22),

              _buildSectionHeader('2. User Account and Eligibility'),
              const SizedBox(height: 10),
              _buildBulletList([
                'Users must be at least 18 years old and legally eligible to use the platform.',
                'Users must provide accurate and complete information during registration.',
                'Each user is responsible for maintaining the confidentiality of their account credentials and password.',
                'Users must not share their login credentials with unauthorized persons.',
                'Users must complete applicable KYC verification requirements wherever necessary.',
                'DiziFin reserves the right to restrict or suspend accounts involved in suspicious or unauthorized activities.',
              ]),
              const SizedBox(height: 22),

              _buildSectionHeader('3. Payment Mechanism'),
              const SizedBox(height: 10),
              _buildBulletList([
                'All payments and transactions are subject to the applicable service charges and payment conditions.',
                'Users must ensure sufficient wallet balance before initiating a transaction.',
                'Users must verify transaction details before confirming payments.',
                'Service charges may change depending on applicable business and regulatory requirements.',
                'DiziFin may reject transactions that do not meet the required conditions.',
              ]),
              const SizedBox(height: 22),

              _buildSectionHeader('4. Settlement and Transactions'),
              const SizedBox(height: 10),
              _buildBulletList([
                'Transaction details, including amount, date, time and transaction reference, may be available through the application.',
                'Users should verify transaction records regularly.',
                'Any transaction discrepancy should be reported to customer support.',
                'Transactions processed through third-party service providers are subject to their respective terms and conditions.',
                'Disputed transactions will be reviewed according to applicable procedures.',
              ]),
              const SizedBox(height: 22),

              _buildSectionHeader('5. Fraudulent Transactions'),
              const SizedBox(height: 10),
              _buildBulletList([
                'Users must not engage in fraudulent, unauthorized or suspicious transactions.',
                'Any suspected fraudulent activity may result in account suspension or further investigation.',
                'Users may be required to provide supporting documents for disputed transactions.',
                'DiziFin reserves the right to take appropriate action in accordance with applicable laws and regulations.',
              ]),
              const SizedBox(height: 22),

              _buildSectionHeader('6. DiziFin\'s Responsibilities'),
              const SizedBox(height: 10),
              _buildBulletList([
                'DiziFin aims to provide reliable and efficient services.',
                'The company will provide reasonable assistance regarding service-related queries and complaints.',
                'DiziFin will take appropriate measures to protect user information.',
                'Services may occasionally be unavailable due to maintenance, technical issues or third-party service interruptions.',
              ]),
              const SizedBox(height: 22),

              _buildSectionHeader('7. User Responsibilities'),
              const SizedBox(height: 10),
              _buildBulletList([
                'Users must provide genuine and accurate information.',
                'Users must use the platform only for lawful purposes.',
                'Users must not misuse the application or attempt unauthorized access.',
                'Users must keep their account information secure.',
                'Users should verify all transaction details before proceeding.',
                'Users must follow applicable laws, regulations and platform guidelines.',
              ]),
              const SizedBox(height: 22),

              _buildSectionHeader('8. User Representations and Warranties'),
              const SizedBox(height: 10),
              _buildParagraph('By using DiziFin, users confirm that:'),
              const SizedBox(height: 8),
              _buildBulletList([
                'They have read and understood these Terms and Conditions.',
                'They have the legal authority to use the platform.',
                'The information provided by them is accurate.',
                'Their use of the platform does not violate applicable laws or third-party rights.',
              ]),
              const SizedBox(height: 22),

              _buildSectionHeader('9. Changes to Terms and Conditions'),
              const SizedBox(height: 10),
              _buildParagraph(
                'DiziFin reserves the right to modify, update or revise these Terms and Conditions '
                'when necessary. Updated terms will be made available through the platform. '
                'Users are encouraged to review them periodically.',
              ),
              const SizedBox(height: 22),

              _buildSectionHeader('10. Contact and Customer Support'),
              const SizedBox(height: 10),
              _buildParagraph(
                'For questions, complaints or assistance regarding these Terms and Conditions, '
                'users may contact the DiziFin customer support team through the available '
                'support channels.',
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.primaryText,
        fontSize: 18,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.primaryText,
        fontSize: 17,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
      ),
    );
  }

  Widget _buildParagraph(String text) {
    return Text(
      text,
      textAlign: TextAlign.start,
      style: const TextStyle(
        color: AppColors.primaryText,
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.55,
      ),
    );
  }

  Widget _buildBulletList(List<String> items) {
    return Column(
      children: items.map((item) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0, left: 4.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 2.0),
                child: Text(
                  '• ',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 18,
                    height: 1.4,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  item,
                  style: const TextStyle(
                    color: AppColors.primaryText,
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
