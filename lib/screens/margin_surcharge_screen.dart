import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import '../constants/app_assets.dart';

class MarginSurchargeScreen extends StatefulWidget {
  const MarginSurchargeScreen({super.key});

  @override
  State<MarginSurchargeScreen> createState() => _MarginSurchargeScreenState();
}

class _MarginSurchargeScreenState extends State<MarginSurchargeScreen> {
  final Set<String> _expandedCategories = {};

  static const List<Map<String, String>> _categories = [
    {
      'title': 'Prepaid',
      'subtitle': 'MOBILE_NUMBER',
      'icon': AppAssets.prepaidIcon,
    },
    {
      'title': 'DTH',
      'subtitle': 'OPERATOR',
      'icon': AppAssets.dthIcon,
    },
    {
      'title': 'Postpaid',
      'subtitle': 'OPERATOR',
      'icon': AppAssets.postpaidIcon,
    },
    {
      'title': 'Electricity',
      'subtitle': 'OPERATOR',
      'icon': AppAssets.electricityIcon,
    },
    {
      'title': 'Google Play',
      'subtitle': 'OPERATOR',
      'icon': AppAssets.googlePlayIcon,
    },
    {
      'title': 'Fastag',
      'subtitle': 'OPERATOR',
      'icon': AppAssets.fastagIcon,
    },
    {
      'title': 'Jio Live',
      'subtitle': 'OPERATOR',
      'icon': AppAssets.jioLiveIcon,
    },
  ];

  void _toggleCategory(String title) {
    setState(() {
      if (_expandedCategories.contains(title)) {
        _expandedCategories.remove(title);
      } else {
        _expandedCategories.add(title);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Margin & Surcharge Rates',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Margin & Surcharge Explanation Card
              _buildExplanationCard(),

              const SizedBox(height: 16),

              // Expandable Category Cards
              ..._categories.map((cat) => _buildCategoryCard(cat)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExplanationCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.lightBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Margin (Earned Profit)
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.success,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Margin (Earned Profit)',
                style: TextStyle(
                  color: AppColors.success,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Padding(
            padding: EdgeInsets.only(left: 16.0),
            child: Text(
              'Margin is the amount earned on each transaction (Percentage or Flat Rupees).',
              style: TextStyle(
                color: AppColors.primaryText,
                fontSize: 12.5,
                height: 1.35,
              ),
            ),
          ),
          const SizedBox(height: 8),
          _buildExampleBox(
            text: '• % Example: ₹1000 recharge with 3% margin = ₹30 earnings',
            bgColor: const Color(0xFFEAF8F1),
            borderColor: const Color(0xFFD1FAE5),
            textColor: const Color(0xFF15803D),
          ),
          const SizedBox(height: 6),
          _buildExampleBox(
            text: '• Flat ₹ Example: ₹1000 bill with ₹3 flat margin = ₹3 earnings',
            bgColor: const Color(0xFFEAF8F1),
            borderColor: const Color(0xFFD1FAE5),
            textColor: const Color(0xFF15803D),
          ),

          const SizedBox(height: 14),

          // Surcharge (Extra Fee)
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.error,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Surcharge (Extra Fee)',
                style: TextStyle(
                  color: AppColors.error,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Padding(
            padding: EdgeInsets.only(left: 16.0),
            child: Text(
              'Surcharge is an additional service processing charge.',
              style: TextStyle(
                color: AppColors.primaryText,
                fontSize: 12.5,
                height: 1.35,
              ),
            ),
          ),
          const SizedBox(height: 8),
          _buildExampleBox(
            text: '• % Example: ₹1000 bill with 1% surcharge = ₹1010 total payment',
            bgColor: const Color(0xFFFEF2F2),
            borderColor: const Color(0xFFFECACA),
            textColor: const Color(0xFFB91C1C),
          ),
          const SizedBox(height: 6),
          _buildExampleBox(
            text: '• Flat ₹ Example: ₹1000 bill with ₹1 flat surcharge = ₹1001 total payment',
            bgColor: const Color(0xFFFEF2F2),
            borderColor: const Color(0xFFFECACA),
            textColor: const Color(0xFFB91C1C),
          ),

          const SizedBox(height: 10),

          const Text(
            '* Tap any category to view live rates.',
            style: TextStyle(
              color: AppColors.secondaryText,
              fontSize: 11.5,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExampleBox({
    required String text,
    required Color bgColor,
    required Color borderColor,
    required Color textColor,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(left: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          height: 1.35,
        ),
      ),
    );
  }

  Widget _buildCategoryCard(Map<String, String> category) {
    final title = category['title']!;
    final subtitle = category['subtitle']!;
    final iconPath = category['icon']!;
    final isExpanded = _expandedCategories.contains(title);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border, width: 1.2),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () => _toggleCategory(title),
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: AppColors.iconContainerBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border, width: 1),
                    ),
                    child: SvgPicture.asset(
                      iconPath,
                      width: 24,
                      height: 24,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            color: AppColors.primaryText,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: const TextStyle(
                            color: AppColors.secondaryText,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: AppColors.lightBackground,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.border, width: 1),
                    ),
                    child: Icon(
                      isExpanded
                          ? Icons.arrow_drop_up_rounded
                          : Icons.arrow_drop_down_rounded,
                      color: AppColors.primary,
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded) ...[
            const Divider(height: 1, color: AppColors.border),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  const Icon(
                    Icons.info_outline_rounded,
                    size: 16,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Live margin & surcharge rates for $title require an active server connection.',
                      style: const TextStyle(
                        color: AppColors.secondaryText,
                        fontSize: 12,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
