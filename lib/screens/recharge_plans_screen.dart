import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/recharge_plan.dart';
import '../services/prepaid_recharge_service.dart';
import '../utils/app_helpers.dart';

class RechargePlansScreen extends StatefulWidget {
  final String mobileNumber;
  final String operator;
  final String circle;

  const RechargePlansScreen({
    super.key,
    required this.mobileNumber,
    required this.operator,
    required this.circle,
  });

  @override
  State<RechargePlansScreen> createState() => _RechargePlansScreenState();
}

class _RechargePlansScreenState extends State<RechargePlansScreen> {
  late final TextEditingController _searchController;
  late List<String> _categories;
  late String _selectedCategory;
  String? _selectedQuickFilter;
  String _searchAmount = '';

  static const List<String> _quickFilters = [
    'Unlimited 5G',
    '28 days',
    '56 days',
    '84 days',
    '1.5 GB/day',
    '2 GB/day',
  ];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _categories = PrepaidRechargeService.getCategoriesForOperator(widget.operator);
    _selectedCategory = _categories.isNotEmpty ? _categories.first : 'Popular Plans';
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onCategorySelected(String category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  void _onQuickFilterTapped(String filter) {
    setState(() {
      if (_selectedQuickFilter == filter) {
        _selectedQuickFilter = null; // Toggle off -> restores category tabs
      } else {
        _selectedQuickFilter = filter;
      }
    });
  }

  void _resetQuickFilter() {
    setState(() {
      _selectedQuickFilter = null;
    });
  }

  void _onSearchChanged(String value) {
    setState(() {
      _searchAmount = value;
    });
  }

  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _searchAmount = '';
      _selectedQuickFilter = null;
    });
  }

  void _showPlanDetailsBottomSheet(RechargePlan plan) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFCBD5E1),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '₹${plan.amount}',
                  style: const TextStyle(
                    color: AppColors.primaryText,
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Validity: ${plan.validity}',
                    style: const TextStyle(
                      color: Color(0xFF334155),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '${widget.operator} • ${widget.mobileNumber} (${widget.circle})',
              style: const TextStyle(
                color: Color(0xFF64748B),
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Divider(height: 28, color: Color(0xFFE2E8F0)),
            Text(
              plan.formattedDescription,
              style: const TextStyle(
                color: Color(0xFF334155),
                fontSize: 14,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  AppHelpers.showFeatureSnackBar(
                    context,
                    'Proceeding to pay ₹${plan.amount} for ${widget.mobileNumber}',
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF66BFBF),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Proceed to Recharge ₹${plan.amount}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final plans = PrepaidRechargeService.getPlans(
      operator: widget.operator,
      circle: widget.circle,
      category: _selectedQuickFilter != null ? null : _selectedCategory,
      searchAmount: _searchAmount,
      quickFilter: _selectedQuickFilter,
    );

    final initialLetter = widget.operator.isNotEmpty
        ? widget.operator.substring(0, 1).toUpperCase()
        : 'O';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(68),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 0.5,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF66BFBF)),
            onPressed: () => Navigator.of(context).pop(),
          ),
          titleSpacing: 0,
          title: Row(
            children: [
              // Avatar with first letter of operator (Reference Images 1 & 2)
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F9F9),
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFE4F1F1), width: 1.2),
                ),
                alignment: Alignment.center,
                child: Text(
                  initialLetter,
                  style: const TextStyle(
                    color: Color(0xFF66BFBF),
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Operator, Mobile Number and Circle Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.operator,
                      style: const TextStyle(
                        color: Color(0xFF173D43),
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      widget.mobileNumber,
                      style: const TextStyle(
                        color: Color(0xFF7B8790),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      '${widget.circle} • Prepaid',
                      style: const TextStyle(
                        color: Color(0xFF94A3B8),
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search By Amount Field (Reference Images 1 & 2)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
              child: Container(
                height: 46,
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFE4F1F1)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    const Text(
                      '₹',
                      style: TextStyle(
                        color: Color(0xFF66BFBF),
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        keyboardType: TextInputType.number,
                        style: const TextStyle(
                          color: Color(0xFF173D43),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                        decoration: const InputDecoration(
                          hintText: 'Search By Amount (e.g. 299)...',
                          hintStyle: TextStyle(
                            color: Color(0xFF7B8790),
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(vertical: 10),
                        ),
                        onChanged: _onSearchChanged,
                      ),
                    ),
                    if (_searchAmount.isNotEmpty)
                      InkWell(
                        onTap: () {
                          _searchController.clear();
                          _onSearchChanged('');
                        },
                        child: const Icon(
                          Icons.close,
                          size: 18,
                          color: Color(0xFF7B8790),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // Quick Filter Chips (Horizontal Scroll, Reference Images 1 & 2)
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _quickFilters.length,
                separatorBuilder: (context, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final filter = _quickFilters[index];
                  final isSelected = _selectedQuickFilter == filter;

                  return InkWell(
                    onTap: () => _onQuickFilterTapped(filter),
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFFFFF7ED) : Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: isSelected ? const Color(0xFFF97316) : const Color(0xFFE4F1F1),
                          width: isSelected ? 1.4 : 1,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        filter,
                        style: TextStyle(
                          color: isSelected ? const Color(0xFFEA580C) : const Color(0xFF173D43),
                          fontSize: 12,
                          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            // Conditional rendering:
            // If no quick filter is selected -> Show category tabs.
            // If a quick filter is selected -> Hide category tabs and show Active Filter section.
            if (_selectedQuickFilter == null)
              _buildCategoryTabsSection()
            else
              _buildActiveFilterSection(),

            const SizedBox(height: 8),

            // Vertically Scrollable Recharge Plan Cards
            Expanded(
              child: plans.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                      itemCount: plans.length,
                      itemBuilder: (context, index) {
                        final plan = plans[index];
                        return _buildPlanCard(plan);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryTabsSection() {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final cat = _categories[index];
          final isSelected = _selectedCategory == cat;

          return InkWell(
            onTap: () => _onCategorySelected(cat),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF66BFBF) : const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(20),
              ),
              alignment: Alignment.center,
              child: Text(
                cat,
                style: TextStyle(
                  color: isSelected ? Colors.white : const Color(0xFF173D43),
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildActiveFilterSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Text(
                'Active Filter: ',
                style: TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                _selectedQuickFilter!,
                style: const TextStyle(
                  color: Color(0xFF66BFBF),
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          InkWell(
            onTap: _resetQuickFilter,
            borderRadius: BorderRadius.circular(6),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Text(
                'Reset',
                style: TextStyle(
                  color: Color(0xFFE53935),
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanCard(RechargePlan plan) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE4F1F1)),
      ),
      child: InkWell(
        onTap: () => _showPlanDetailsBottomSheet(plan),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Row: Amount & Validity Badge (Reference Images 1 & 2)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '₹${plan.amount}',
                    style: const TextStyle(
                      color: Color(0xFF173D43),
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F9F9),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFFE4F1F1), width: 0.8),
                    ),
                    child: Text(
                      'Validity: ${plan.validity}',
                      style: const TextStyle(
                        color: Color(0xFF173D43),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Plan Details (Pipe-separated, Reference Images 1 & 2)
              Text(
                plan.formattedDescription,
                style: const TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 12.5,
                  height: 1.45,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.search_off_rounded,
              size: 54,
              color: Color(0xFF94A3B8),
            ),
            const SizedBox(height: 14),
            const Text(
              'No Plans Found',
              style: TextStyle(
                color: Color(0xFF173D43),
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'No recharge plans match your search or filter. Try a different amount or category.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF64748B),
                fontSize: 13,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 18),
            OutlinedButton(
              onPressed: _resetFilters,
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF66BFBF),
                side: const BorderSide(color: Color(0xFF66BFBF)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Reset Filters'),
            ),
          ],
        ),
      ),
    );
  }
}
