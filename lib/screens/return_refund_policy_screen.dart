import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import '../constants/app_assets.dart';

class ReturnRefundPolicyScreen extends StatelessWidget {
  const ReturnRefundPolicyScreen({super.key});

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
          'Return, Refund & Cancellation Policy',
          style: TextStyle(
            color: AppColors.primaryText,
            fontSize: 16,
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
              _buildSectionHeader('Refund Policy'),
              const SizedBox(height: 10),
              _buildParagraph(
                'Thank you for using DiziFin, the leading mobile recharge and utility payments platform '
                'provided by Dizipay Innovations Private Limited. We strive to provide excellent service and '
                'ensure customer satisfaction. This refund policy outlines the terms and conditions regarding '
                'refunds for transactions made through the DiziFin platform.',
              ),
              const SizedBox(height: 20),

              _buildSectionHeader('1. Eligibility for Refunds'),
              const SizedBox(height: 10),
              _buildParagraph(
                '1.1 DiziFin will provide refunds only in the following case:\n\n'
                'a) If a mobile recharge, utility payment or other transaction fails due to technical '
                'issues or errors on our platform.',
              ),
              const SizedBox(height: 12),
              _buildParagraph(
                '1.2 Refund requests for failed transactions must be reported by the user within 48 hours '
                'from the date of the failed transaction.',
              ),
              const SizedBox(height: 20),

              _buildSectionHeader('2. Refund Request Process'),
              const SizedBox(height: 10),
              _buildParagraph(
                '2.1 To request a refund for a failed transaction, the user must contact DiziFin customer '
                'support within 48 hours from the date of the failed transaction.',
              ),
              const SizedBox(height: 12),
              _buildParagraph('2.2 The user must provide the following details:'),
              const SizedBox(height: 6),
              _buildBulletItem('a) Transaction ID or reference number.'),
              _buildBulletItem('b) Mobile number for which the recharge was intended.'),
              _buildBulletItem('c) Date and time of the transaction.'),
              _buildBulletItem('d) Reason for the refund request.'),
              const SizedBox(height: 12),
              _buildParagraph(
                '2.3 Refund requests can be submitted by contacting our customer support via email or phone. '
                'Contact details are available in the Help & Support section of the application.',
              ),
              const SizedBox(height: 20),

              _buildSectionHeader('3. Refund Processing'),
              const SizedBox(height: 10),
              _buildParagraph(
                '3.1 DiziFin will review the refund request and the provided details within 7 working days '
                'of receiving the request.',
              ),
              const SizedBox(height: 12),
              _buildParagraph(
                '3.2 If the refund request for a failed transaction is approved, the refund amount will be '
                'credited to the user\'s DiziFin wallet within 3-5 working days.',
              ),
              const SizedBox(height: 12),
              _buildParagraph(
                '3.3 The refunded amount can be used for future mobile recharges or other transactions on the '
                'DiziFin platform.',
              ),
              const SizedBox(height: 20),

              _buildSectionHeader('4. Refund Exceptions'),
              const SizedBox(height: 10),
              _buildParagraph(
                '4.1 DiziFin will not provide refunds for transactions that fail due to errors in user inputs, '
                'including incorrect mobile numbers, wrong operator selection, or other user-related errors.',
              ),
              const SizedBox(height: 12),
              _buildParagraph(
                '4.2 DiziFin will not entertain refund requests made after the specified 48 hours timeframe '
                'for failed transactions.',
              ),
              const SizedBox(height: 12),
              _buildParagraph(
                '4.3 The customer is not allowed to withdraw the amount added in the DiziFin wallet. The same '
                'can only be utilized for Utility Payments and Recharges on the Platform.',
              ),
              const SizedBox(height: 20),

              _buildSectionHeader('5. Changes to the Refund Policy'),
              const SizedBox(height: 10),
              _buildParagraph(
                '5.1 DiziFin reserves the right to modify or update this refund policy at any time. Any '
                'changes to the policy will be effective immediately upon posting on our platform.',
              ),
              const SizedBox(height: 12),
              _buildParagraph(
                '5.2 It is the user\'s responsibility to review the refund policy periodically to stay '
                'informed about any updates or changes.',
              ),
              const SizedBox(height: 20),

              _buildParagraph(
                'If you have any questions or concerns regarding our refund policy, please contact our '
                'customer support team at Support@dizifin.in, who will be happy to assist you.',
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

  Widget _buildBulletItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 12.0, bottom: 6.0),
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.primaryText,
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
          height: 1.45,
        ),
      ),
    );
  }
}
