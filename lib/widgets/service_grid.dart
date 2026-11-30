import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import '../constants/app_assets.dart';

class ServiceItemData {
  final String title;
  final String iconPath;

  const ServiceItemData({
    required this.title,
    required this.iconPath,
  });
}

class ServiceGrid extends StatelessWidget {
  final Function(String title)? onServiceSelected;
  final Color? itemBackgroundColor;
  final Color? itemBorderColor;

  const ServiceGrid({
    super.key,
    this.onServiceSelected,
    this.itemBackgroundColor,
    this.itemBorderColor,
  });

  static const List<ServiceItemData> services = [
    ServiceItemData(title: 'Prepaid', iconPath: AppAssets.prepaidIcon),
    ServiceItemData(title: 'DTH', iconPath: AppAssets.dthIcon),
    ServiceItemData(title: 'Postpaid', iconPath: AppAssets.postpaidIcon),
    ServiceItemData(title: 'Electricity', iconPath: AppAssets.electricityIcon),
    ServiceItemData(title: 'Google Play', iconPath: AppAssets.googlePlayIcon),
    ServiceItemData(title: 'Fastag', iconPath: AppAssets.fastagIcon),
    ServiceItemData(title: 'Jio Live', iconPath: AppAssets.jioLiveIcon),
    ServiceItemData(title: 'BBPS', iconPath: AppAssets.bbpsIcon),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: services.length,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 18,
        crossAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemBuilder: (context, index) {
        final service = services[index];
        return InkWell(
          onTap: () => onServiceSelected?.call(service.title),
          borderRadius: BorderRadius.circular(30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: itemBackgroundColor ?? AppColors.iconContainerBg,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: itemBorderColor ?? AppColors.border,
                    width: 1.2,
                  ),
                ),
                padding: const EdgeInsets.all(13),
                child: SvgPicture.asset(
                  service.iconPath,
                  width: 28,
                  height: 28,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                service.title,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.primaryText,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
