import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:multivendorsapp/core/constants/app_constants.dart';
import 'package:multivendorsapp/core/constants/font_manger.dart';
import 'package:multivendorsapp/core/constants/styles_manger.dart';
import 'package:multivendorsapp/core/theme/colors.dart';
import 'package:multivendorsapp/core/routing/routes.dart';
import 'package:multivendorsapp/core/widgets/app_button.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';

class StartSelectLocationPage extends StatelessWidget {
  const StartSelectLocationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // Logo
              Image.asset(AppConstants.logoDark, height: 40),

              const Spacer(flex: 1),

              // Title
              Text(
                'ما هو موقعك؟',
                style: getBoldStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size24,
                  color: AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 10),

              // Description
              Text(
                'نحن بحاجة إلى معرفة موقعك الحالي لاقتراح أفضل الخدمات والمتاجر القريبة منك.',
                style: getRegularStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size14,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.start,
              ),

              const Spacer(flex: 2),

              // Location illustration
              Center(
                child: Image.asset(
                  AppConstants.locationImage,
                  width: 200,
                  height: 200,
                ),
              ),

              const Spacer(flex: 3),

              // Share location button (filled)
              AppButton.filled(
                text: 'مشاركة موقعي الحالي',
                icon: Iconsax.location,
                onPressed: () {
                  // MIGRATION_TODO: implement GPS location detection then navigate to selectAddress
                  Navigator.pushNamed(context, Routes.selectAddress);
                },
              ),

              const SizedBox(height: 16),

              // Enter address manually button (outlined)
              AppButton.outlined(
                text: 'أدخل العنوان يدويا',
                onPressed: () {
                  Navigator.pushNamed(context, Routes.addresses);
                },
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
