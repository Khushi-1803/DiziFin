import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import '../constants/app_assets.dart';

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  bool _isCategoriesExpanded = true;
  String _selectedCategory = 'Prepaid'; // 'Prepaid' or 'DTH'

  static const Color _unselectedCardColor = Color(0xFFEFFBF5);
  static const Color _selectedCardColor = Color(0xFFBCEFD6);
  static const Color _blueIconColor = Color(0xFF1E60D0);

  final Map<String, List<String>> _processes = {
    'Prepaid': [
      'Step 1: Open App',
      'Step 2: Go to Registration',
      'Step 3: Fill details',
      'Step 4: Submit',
    ],
    'DTH': [
      'Step 1: Go to Wallet',
      'Step 2: Click Add Money',
      'Step 3: Choose method',
      'Step 4: Confirm payment',
    ],
  };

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
          'FAQs',
          style: TextStyle(
            color: AppColors.primaryText,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Categories Header with Expand/Collapse Icon
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Categories',
                    style: TextStyle(
                      color: AppColors.primaryText,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.2,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      setState(() {
                        _isCategoriesExpanded = !_isCategoriesExpanded;
                      });
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.primary,
                          width: 1.8,
                        ),
                      ),
                      child: Icon(
                        _isCategoriesExpanded
                            ? Icons.keyboard_arrow_up_rounded
                            : Icons.keyboard_arrow_down_rounded,
                        color: AppColors.primary,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Category Cards (Expandable)
              if (_isCategoriesExpanded) ...[
                Row(
                  children: [
                    // Prepaid Card
                    Expanded(
                      child: _buildCategoryCard(
                        title: 'Prepaid',
                        iconData: Icons.person_add_alt_outlined,
                        isSelected: _selectedCategory == 'Prepaid',
                        onTap: () {
                          setState(() {
                            _selectedCategory = 'Prepaid';
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 14),
                    // DTH Card
                    Expanded(
                      child: _buildCategoryCard(
                        title: 'DTH',
                        iconData: Icons.account_balance_wallet_outlined,
                        isSelected: _selectedCategory == 'DTH',
                        onTap: () {
                          setState(() {
                            _selectedCategory = 'DTH';
                          });
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                // Process Section
                _buildProcessSection(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryCard({
    required String title,
    required IconData iconData,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 92,
        decoration: BoxDecoration(
          color: isSelected ? _selectedCardColor : _unselectedCardColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              iconData,
              color: _blueIconColor,
              size: 26,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                color: AppColors.primaryText,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProcessSection() {
    final steps = _processes[_selectedCategory] ?? [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$_selectedCategory - Process',
          style: const TextStyle(
            color: AppColors.primaryText,
            fontSize: 16,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 14),
        ...steps.map(
          (step) => Padding(
            padding: const EdgeInsets.only(bottom: 4.0),
            child: Text(
              step,
              style: const TextStyle(
                color: AppColors.primaryText,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                height: 1.55,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
