import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/app_colors.dart';
import '../constants/app_assets.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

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
          'Privacy Policy',
          style: TextStyle(
            color: AppColors.primaryText,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: AppColors.border, height: 1.0),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionHeader('Privacy Policy for DiziFin'),
              const SizedBox(height: 10),
              _buildParagraph(
                'DiziFin, operated by Dizipay Innovations Private Limited [CIN: U47912UP2022PTC168971] '
                '(referred to as "we", "us", or "our"), acknowledges and respects the right to privacy '
                'of every individual and is committed to safeguarding their personal and sensitive '
                'personal data or information. This Privacy Policy applies to all visitors, registered '
                'users, and account holders accessing our mobile application and related online services '
                '(collectively, the "Platform").',
              ),
              const SizedBox(height: 14),
              _buildParagraph(
                'By accessing or using the Platform, the User agrees to the terms of this Policy and '
                'our general Terms and Conditions. We encourage users to read this document carefully '
                'to understand our practices regarding data collection, processing, and protection.',
              ),
              const SizedBox(height: 22),

              _buildSectionHeader('Definitions'),
              const SizedBox(height: 10),
              _buildSubHeader('"Personal Information"'),
              const SizedBox(height: 6),
              _buildParagraph(
                'Refers to any information relating to a natural person that directly or indirectly, '
                'in combination with other available information, can identify such person. This includes '
                'details such as full name, residential address, telephone/mobile number, email address, '
                'and related identifying details.',
              ),
              const SizedBox(height: 12),
              _buildSubHeader(
                '"Sensitive Personal Data or Information (SPDI)"',
              ),
              const SizedBox(height: 6),
              _buildParagraph(
                'Encompasses passwords, bank account details, credit/debit card credentials, biometric '
                'information, and physical, physiological, or mental health data. Information freely available '
                'in the public domain or under the Right to Information Act is not regarded as SPDI.',
              ),
              const SizedBox(height: 12),
              _buildSubHeader('"Payment Data"'),
              const SizedBox(height: 6),
              _buildParagraph(
                'Includes end-to-end transaction details required to execute payment instructions, '
                'such as customer identifier, originating and beneficiary account details, OTP/PIN/credentials '
                'processed securely, transaction timestamps, and amounts.',
              ),
              const SizedBox(height: 22),

              _buildSectionHeader(
                'User Consent, Information Collected and Purpose',
              ),
              const SizedBox(height: 10),
              _buildParagraph(
                'When accessing services on our Platform, users give consent to the collection, '
                'storage, and lawful processing of their data. The data collected may include:',
              ),
              const SizedBox(height: 8),
              _buildBulletList([
                'Full name, age, and profile credentials',
                'Mobile number, email address, and postal address',
                'Government-issued identifiers (such as PAN) where required for compliance',
                'Payment details including payment instrument data and billing records',
                'Device information, IP address, and unique application identifiers',
                'Transaction records, service logs, and customer support communications',
              ]),
              const SizedBox(height: 12),
              _buildParagraph(
                'We use this information to deliver secure recharge and bill payment services, '
                'verify transactions, detect and prevent fraud, resolve technical issues, '
                'and comply with regulatory requirements.',
              ),
              const SizedBox(height: 22),

              _buildSectionHeader('Manner of Information Collection'),
              const SizedBox(height: 10),
              _buildParagraph(
                'We collect information provided directly by users during account registration, '
                'bill payment requests, and customer support queries. Additionally, analytical data '
                'and device logs may be captured automatically to improve service reliability and security.',
              ),
              const SizedBox(height: 22),

              _buildSectionHeader('Disclosure of Information'),
              const SizedBox(height: 10),
              _buildParagraph(
                'We do not sell or rent user information. Data may be shared with trusted banking partners, '
                'licensed payment aggregators, and service operators solely to execute requested financial '
                'transactions. We may also disclose information where mandated by applicable law, regulatory '
                'directives, or judicial orders.',
              ),
              const SizedBox(height: 22),

              _buildSectionHeader('Use of Cookies and Other Technologies'),
              const SizedBox(height: 10),
              _buildParagraph(
                'Our Platform may utilize cookies and secure session tokens to identify active user sessions, '
                'preserve application preferences, and analyze system performance. Users may manage cookie '
                'preferences through their device settings.',
              ),
              const SizedBox(height: 22),

              _buildSectionHeader('Links to Third-Party Websites'),
              const SizedBox(height: 10),
              _buildParagraph(
                'The Platform may display links to partner or third-party websites. DiziFin is not '
                'responsible for the privacy practices, content, or policies of third-party platforms. '
                'Users are encouraged to review third-party policies independently.',
              ),
              const SizedBox(height: 22),

              _buildSectionHeader('Correction and Updating of Information'),
              const SizedBox(height: 10),
              _buildParagraph(
                'Users may review, update, or correct their account details by accessing the Profile section '
                'within the application or by contacting our customer support team.',
              ),
              const SizedBox(height: 22),

              _buildSectionHeader('Retention of Information'),
              const SizedBox(height: 10),
              _buildParagraph(
                'Personal information is retained only for as long as necessary to fulfill the purposes '
                'for which it was collected, resolve disputes, and comply with legal or accounting requirements.',
              ),
              const SizedBox(height: 22),

              _buildSectionHeader('Advertising & Mailers'),
              const SizedBox(height: 10),
              _buildParagraph(
                'DiziFin may send service-related notifications and promotional communications to registered '
                'users. Users may opt out of non-essential promotional communications at any time through '
                'profile settings or by using the unsubscribe link provided in mailers.',
              ),
              const SizedBox(height: 22),

              _buildSectionHeader('Data Protection & Security'),
              const SizedBox(height: 10),
              _buildParagraph(
                'We maintain industry-standard security safeguards, firewalls, and data encryption to '
                'prevent unauthorized access, alteration, or disclosure of user data. Access is strictly '
                'restricted to authorized personnel with a legitimate business need.',
              ),
              const SizedBox(height: 16),
              _buildParagraph(
                'For questions or concerns regarding this Privacy Policy, please reach out to our team at '
                'Support@dizifin.in.',
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.primaryText,
        fontSize: 16,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
      ),
    );
  }

  Widget _buildSubHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.primaryText,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildParagraph(String text) {
    return Text(
      text,
      textAlign: TextAlign.start,
      style: const TextStyle(
        color: AppColors.primaryText,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.55,
      ),
    );
  }

  Widget _buildBulletList(List<String> items) {
    return Column(
      children: items.map((item) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 6.0, left: 4.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '• ',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 16,
                  height: 1.4,
                ),
              ),
              Expanded(
                child: Text(
                  item,
                  style: const TextStyle(
                    color: AppColors.primaryText,
                    fontSize: 13.5,
                    height: 1.45,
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
