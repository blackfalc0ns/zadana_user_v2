import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:multivendorsapp/core/theme/colors.dart';
import 'package:multivendorsapp/core/constants/font_manger.dart';
import 'package:multivendorsapp/core/constants/styles_manger.dart';
import 'package:multivendorsapp/core/widgets/app_button.dart';
import '../../../../core/utils/extensions/context_ext.dart';

/// ── Top Bar Widget Component ──
class TopBarWidget extends StatelessWidget {
  final TextEditingController searchController;
  final VoidCallback onBackPressed;
  final Function(String) onSearch;

  const TopBarWidget({
    super.key,
    required this.searchController,
    required this.onBackPressed,
    required this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 8,
      left: 16,
      right: 16,
      child: Column(
        children: [
          Row(
            children: [
              // Back button
              CircleButton(
                icon: Icons.arrow_back,
                onTap: onBackPressed,
              ),
              const SizedBox(width: 12),
              // Search bar
              Expanded(
                child: SearchBarWidget(
                  controller: searchController,
                  onSearch: onSearch,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// ── Circle Button Widget Component ──
class CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const CircleButton({
    super.key,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.surface,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: AppColors.textPrimary,
          size: 20,
        ),
      ),
    );
  }
}

/// ── Search Bar Widget Component ──
class SearchBarWidget extends StatelessWidget {
  final TextEditingController controller;
  final Function(String) onSearch;

  const SearchBarWidget({
    super.key,
    required this.controller,
    required this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        style: getRegularStyle(
          fontFamily: FontConstant.cairo,
          fontSize: FontSize.size14,
          color: AppColors.textPrimary,
        ),
        decoration: InputDecoration(
          hintText: context.l.searchLocation,
          hintStyle: getRegularStyle(
            fontFamily: FontConstant.cairo,
            fontSize: FontSize.size14,
            color: AppColors.textSecondary,
          ),
          prefixIcon: const Icon(
            Iconsax.search_normal,
            color: AppColors.textSecondary,
            size: 20,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        ),
        onChanged: onSearch,
      ),
    );
  }
}
