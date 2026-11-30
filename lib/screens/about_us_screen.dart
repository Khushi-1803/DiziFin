import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import '../constants/app_assets.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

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
          'About Us',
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
              _buildParagraph(
                'DiziFin makes the recharge of prepaid DTH account quick and comfortable. '
                'You do not have to visit the retail outlets for getting your online DTH account recharged. '
                'Online DTH Recharge through DiziFin Recharge facilitates recharging of prepaid DTH account for operators like Dish TV, Big TV, Sun Direct, Videocon D2H and Tata Sky.',
              ),
              const SizedBox(height: 16),
              _buildParagraph(
                'Data card recharging service is another amenity that furthers in the list of the services provided by us. '
                'Through our data card recharge service you can recharge prepaid data card connection easily and instantly for BSNL Data Card, Idea Data Card, Reliance Netconnect. '
                'You can now recharge the prepaid data card using our online recharging facility. '
                'So, the customers can now enjoy the benefit of anytime and anywhere connectivity via Internet wirelessly.',
              ),
              const SizedBox(height: 24),
              _buildSectionHeader('History of DiziFin'),
              const SizedBox(height: 12),
              _buildParagraph(
                'Mobile phones have become an important component of our daily life. '
                'It\'s hard to imagine your life without mobile. Gone are the days when it was regarded as a necessity for rich. '
                'Mobile phones have become a necessity for everyone these days. But a mobile without talktime is absolutely useless. '
                'Catering to this need of mobile users we provide instant and easy online recharge of prepaid mobile.',
              ),
              const SizedBox(height: 16),
              _buildParagraph(
                'DiziFin Recharge provides service in India for the mobile networks like Airtel, BSNL ,BSNL - Validity and Vodafone. '
                'Our online recharge service is convenient and fast that facilitates recharge of prepaid mobile at competitive prices through internet. '
                'Recharging is simple, convenient, secure and totally.',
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
}
