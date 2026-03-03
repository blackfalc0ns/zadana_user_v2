import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:multivendorsapp/core/theme/colors.dart';

/// ── Center Pin Widget Component ──
class CenterPinWidget extends StatelessWidget {
  const CenterPinWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.only(bottom: 36),
        child: Icon(
          Iconsax.location5,
          size: 48,
          color: AppColors.primary,
        ),
      ),
    );
  }
}
