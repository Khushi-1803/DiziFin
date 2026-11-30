class RechargePlan {
  final int amount;
  final String validity;
  final int validityDays;
  final String data;
  final double? dailyData;
  final bool isUnlimited5G;
  final String? calls;
  final String? sms;
  final String details;
  final String category;
  final String operator;
  final List<String> circles;

  const RechargePlan({
    required this.amount,
    required this.validity,
    required this.validityDays,
    required this.data,
    this.dailyData,
    this.isUnlimited5G = false,
    this.calls,
    this.sms,
    required this.details,
    required this.category,
    required this.operator,
    this.circles = const [],
  });

  /// Formatted description matching reference screenshots (pipe-separated)
  String get formattedDescription {
    final parts = <String>[];
    if (calls != null && calls!.isNotEmpty) {
      parts.add('Calls : $calls');
    }
    if (data.isNotEmpty) {
      parts.add('Data : $data');
    }
    if (sms != null && sms!.isNotEmpty) {
      parts.add('SMS : $sms');
    }
    if (validity.isNotEmpty) {
      parts.add('Validity : $validity');
    }
    if (details.isNotEmpty) {
      parts.add(details.startsWith('Details :') || details.startsWith('Added benefit :')
          ? details
          : 'Details : $details');
    }
    return parts.join(' | ');
  }
}
