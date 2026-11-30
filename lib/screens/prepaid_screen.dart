import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constants/app_colors.dart';
import '../constants/app_assets.dart';
import '../services/prepaid_recharge_service.dart';
import '../utils/app_helpers.dart';
import 'recharge_plans_screen.dart';

class PrepaidScreen extends StatefulWidget {
  final String? initialMobileNumber;
  final String? initialOperator;
  final String? initialCircle;

  const PrepaidScreen({
    super.key,
    this.initialMobileNumber,
    this.initialOperator,
    this.initialCircle,
  });

  @override
  State<PrepaidScreen> createState() => _PrepaidScreenState();
}

class _PrepaidScreenState extends State<PrepaidScreen> {
  late final TextEditingController _mobileController;
  String? _selectedOperator;
  String? _selectedCircle;
  bool _isValidMobile = false;

  @override
  void initState() {
    super.initState();
    _mobileController = TextEditingController(
      text: widget.initialMobileNumber ?? '',
    );
    _selectedOperator = widget.initialOperator;
    _selectedCircle = widget.initialCircle;
    _checkMobileValidity(_mobileController.text);
  }

  @override
  void dispose() {
    _mobileController.dispose();
    super.dispose();
  }

  bool get _canProceed =>
      _isValidMobile && _selectedOperator != null && _selectedCircle != null;

  void _checkMobileValidity(String value) {
    final clean = value.trim();
    final isValid = clean.length == 10 && RegExp(r'^\d{10}$').hasMatch(clean);
    if (isValid != _isValidMobile) {
      setState(() {
        _isValidMobile = isValid;
      });
    }
  }

  void _onOperatorSelected(String operator) {
    setState(() {
      _selectedOperator = operator;
    });
  }

  void _onCircleSelected(String circle) {
    setState(() {
      _selectedCircle = circle;
    });
  }

  void _onContinuePressed() {
    if (!_canProceed) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RechargePlansScreen(
          mobileNumber: _mobileController.text.trim(),
          operator: _selectedOperator!,
          circle: _selectedCircle!,
        ),
      ),
    ).then((_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  void _showOperatorBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _OperatorSelectionBottomSheet(
        selectedOperator: _selectedOperator,
        onSelect: (op) {
          Navigator.pop(context);
          _onOperatorSelected(op);
        },
      ),
    );
  }

  void _showCircleBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _CircleSelectionBottomSheet(
        selectedCircle: _selectedCircle,
        onSelect: (cir) {
          Navigator.pop(context);
          _onCircleSelected(cir);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: AppBar(
          backgroundColor: const Color(0xFF66BFBF),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: const Text(
            'Prepaid',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Row(
                children: [
                  const Text(
                    'Secured By ',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Image.asset(
                      AppAssets.bharatConnect,
                      height: 18,
                      fit: BoxFit.contain,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Mobile Number Input Card (Reference Images 4 & 5)
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _isValidMobile
                        ? const Color(0xFF66BFBF)
                        : const Color(0xFFE4F1F1),
                    width: 1.2,
                  ),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (_isValidMobile)
                            const Padding(
                              padding: EdgeInsets.only(bottom: 2.0),
                              child: Text(
                                'Mobile Number',
                                style: TextStyle(
                                  color: Color(0xFF66BFBF),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          TextField(
                            controller: _mobileController,
                            keyboardType: TextInputType.phone,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10),
                            ],
                            style: const TextStyle(
                              color: Color(0xFF173D43),
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5,
                            ),
                            decoration: const InputDecoration(
                              hintText: 'Enter 10 digit mobile number',
                              hintStyle: TextStyle(
                                color: Color(0xFF7B8790),
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(vertical: 4),
                            ),
                            onChanged: _checkMobileValidity,
                          ),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        AppHelpers.showFeatureSnackBar(
                          context,
                          'Contact Picker',
                        );
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: const Padding(
                        padding: EdgeInsets.all(4.0),
                        child: Icon(
                          Icons.account_circle_outlined,
                          color: Color(0xFF66BFBF),
                          size: 26,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Select Operator field (always visible)
              InkWell(
                onTap: _showOperatorBottomSheet,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  height: 52,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _selectedOperator != null
                          ? const Color(0xFF66BFBF)
                          : const Color(0xFFE4F1F1),
                      width: 1.2,
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _selectedOperator ?? 'Select Operator',
                        style: TextStyle(
                          color: _selectedOperator != null
                              ? const Color(0xFF173D43)
                              : const Color(0xFF7B8790),
                          fontSize: 15,
                          fontWeight: _selectedOperator != null
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                      const Icon(
                        Icons.keyboard_arrow_down,
                        color: Color(0xFF7B8790),
                        size: 22,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Select Circle field (always visible)
              InkWell(
                onTap: _showCircleBottomSheet,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  height: 52,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _selectedCircle != null
                          ? const Color(0xFF66BFBF)
                          : const Color(0xFFE4F1F1),
                      width: 1.2,
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _selectedCircle ?? 'Select Circle',
                        style: TextStyle(
                          color: _selectedCircle != null
                              ? const Color(0xFF173D43)
                              : const Color(0xFF7B8790),
                          fontSize: 15,
                          fontWeight: _selectedCircle != null
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                      const Icon(
                        Icons.keyboard_arrow_down,
                        color: Color(0xFF7B8790),
                        size: 22,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Continue Button (enabled only when all 3 fields are valid)
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _canProceed ? _onContinuePressed : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF66BFBF),
                    disabledBackgroundColor: const Color(0xFFE4F1F1),
                    foregroundColor: Colors.white,
                    disabledForegroundColor: const Color(0xFF7B8790),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Searchable Operator Selection Bottom Sheet (Reference Image 4)
class _OperatorSelectionBottomSheet extends StatefulWidget {
  final String? selectedOperator;
  final ValueChanged<String> onSelect;

  const _OperatorSelectionBottomSheet({
    this.selectedOperator,
    required this.onSelect,
  });

  @override
  State<_OperatorSelectionBottomSheet> createState() =>
      _OperatorSelectionBottomSheetState();
}

class _OperatorSelectionBottomSheetState
    extends State<_OperatorSelectionBottomSheet> {
  final TextEditingController _searchController = TextEditingController();
  List<String> _filteredOperators = PrepaidRechargeService.operators;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filter(String query) {
    setState(() {
      if (query.trim().isEmpty) {
        _filteredOperators = PrepaidRechargeService.operators;
      } else {
        _filteredOperators = PrepaidRechargeService.operators
            .where(
              (op) => op.toLowerCase().contains(query.toLowerCase().trim()),
            )
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.65,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag Handles (Reference Image 4)
          Center(
            child: Column(
              children: [
                Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFCBD5E1),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFCBD5E1),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Search Field
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: TextField(
              controller: _searchController,
              onChanged: _filter,
              style: const TextStyle(
                color: AppColors.primaryText,
                fontSize: 14,
              ),
              decoration: const InputDecoration(
                hintText: 'Search Operator...',
                hintStyle: TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Operator List
          Flexible(
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: _filteredOperators.length,
              separatorBuilder: (context, index) =>
                  const Divider(height: 1, color: Color(0xFFF1F5F9)),
              itemBuilder: (context, index) {
                final op = _filteredOperators[index];
                final isSelected = op == widget.selectedOperator;

                return InkWell(
                  onTap: () => widget.onSelect(op),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14.0),
                    child: Text(
                      op,
                      style: TextStyle(
                        color: isSelected
                            ? const Color(0xFF66BFBF)
                            : const Color(0xFF173D43),
                        fontSize: 15,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Searchable Circle Selection Bottom Sheet (Reference Image 3)
class _CircleSelectionBottomSheet extends StatefulWidget {
  final String? selectedCircle;
  final ValueChanged<String> onSelect;

  const _CircleSelectionBottomSheet({
    this.selectedCircle,
    required this.onSelect,
  });

  @override
  State<_CircleSelectionBottomSheet> createState() =>
      _CircleSelectionBottomSheetState();
}

class _CircleSelectionBottomSheetState
    extends State<_CircleSelectionBottomSheet> {
  final TextEditingController _searchController = TextEditingController();
  List<String> _filteredCircles = PrepaidRechargeService.circles;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filter(String query) {
    setState(() {
      if (query.trim().isEmpty) {
        _filteredCircles = PrepaidRechargeService.circles;
      } else {
        _filteredCircles = PrepaidRechargeService.circles
            .where((c) => c.toLowerCase().contains(query.toLowerCase().trim()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.75,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag Handles (Reference Image 3)
          Center(
            child: Column(
              children: [
                Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFCBD5E1),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFCBD5E1),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Search Field
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: TextField(
              controller: _searchController,
              onChanged: _filter,
              style: const TextStyle(
                color: AppColors.primaryText,
                fontSize: 14,
              ),
              decoration: const InputDecoration(
                hintText: 'Search Circle...',
                hintStyle: TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Circle List
          Flexible(
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: _filteredCircles.length,
              separatorBuilder: (context, index) =>
                  const Divider(height: 1, color: Color(0xFFF1F5F9)),
              itemBuilder: (context, index) {
                final circle = _filteredCircles[index];
                final isSelected = circle == widget.selectedCircle;

                return InkWell(
                  onTap: () => widget.onSelect(circle),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14.0),
                    child: Text(
                      circle,
                      style: TextStyle(
                        color: isSelected
                            ? const Color(0xFF66BFBF)
                            : const Color(0xFF173D43),
                        fontSize: 15,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
