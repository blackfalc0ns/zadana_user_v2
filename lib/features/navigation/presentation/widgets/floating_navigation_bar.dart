import 'package:flutter/material.dart';
import 'package:multivendorsapp/core/constants/font_manger.dart';
import 'package:multivendorsapp/core/constants/styles_manger.dart';
import 'package:multivendorsapp/core/theme/colors.dart';
import 'package:multivendorsapp/features/favorite/presentation/views/favorite_page.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';
import 'package:multivendorsapp/features/home/presentation/views/home_page.dart';
import '../../data/models/navigation_item.dart';

class FloatingNavigationBar extends StatefulWidget {
  final Color? backgroundColor;
  final Color? selectedItemColor;
  final Color? unselectedItemColor;
  final double? height;
  final EdgeInsets? margin;
  final double? borderRadius;

  const FloatingNavigationBar({
    super.key,
    this.backgroundColor,
    this.selectedItemColor,
    this.unselectedItemColor,
    this.height = 75,
    this.margin = const EdgeInsets.all(15),
    this.borderRadius = 20,
  });

  @override
  State<FloatingNavigationBar> createState() => _FloatingNavigationBarState();
}

class _FloatingNavBarContainer extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;
  final Color? backgroundColor;
  final Color? selectedItemColor;
  final Color? unselectedItemColor;
  final double? height;
  final EdgeInsets? margin;
  final double? borderRadius;

  const _FloatingNavBarContainer({
    required this.selectedIndex,
    required this.onItemSelected,
    this.backgroundColor,
    this.selectedItemColor,
    this.unselectedItemColor,
    this.height,
    this.margin,
    this.borderRadius,
  });

  String _getNavigationLabel(AppLocalizations l10n, String labelKey) {
    switch (labelKey) {
      case 'nav_home':
        return l10n.nav_home;
      case 'nav_favorite':
        return l10n.nav_favorite;
      case 'nav_orders':
        return l10n.nav_orders;
      case 'nav_cart':
        return l10n.nav_cart;
      case 'nav_settings':
        return l10n.nav_settings;
      default:
        return labelKey;
    }
  }

  @override
  Widget build(BuildContext context) {    
final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: margin,
      height: height,
      decoration: BoxDecoration(
        color: isDark ? AppColors.backgroundDark : AppColors.background,
        borderRadius: BorderRadius.circular(borderRadius!),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.1) : Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius!),
        child: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: onItemSelected,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
          unselectedItemColor: isDark ? AppColors.textSecondaryDark : AppColors.textSecondary,
          selectedLabelStyle: getMediumStyle(
            fontSize: FontSize.size11,
            fontFamily: FontConstant.cairo,

          ),
          unselectedLabelStyle: getMediumStyle(
            fontSize: FontSize.size11,
            fontFamily: FontConstant.cairo,
          ),
          items: NavigationItems.items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            final isSelected = selectedIndex == index;
            final l10n = AppLocalizations.of(context)!;

            return BottomNavigationBarItem(
              icon: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: isSelected
                      ? isDark ? AppColors.primary : AppColors.primaryDark
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  item.icon,
                  size: 20,
                  color: isSelected ? (isDark ? AppColors.primary : AppColors.primaryDark) : (isDark ? AppColors.divider : AppColors.dividerDark).withValues(alpha: 0.6),
                ),
              ),
              activeIcon: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.primary : AppColors.primaryDark,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Icon(
                  item.activeIcon,
                  size: 20,
                  color: isDark ? AppColors.textPrimary : AppColors.textPrimaryDark,
                ),
              ),
              label: _getNavigationLabel(l10n, item.labelKey),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _FloatingNavigationBarState extends State<FloatingNavigationBar> {
  int selectedIndex = 0;

  void _onItemSelected(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  Widget _getBodyWidget(int index) {
    final l10n = AppLocalizations.of(context)!;

    switch (index) {
      case 0: // Home
        return HomePage();
      case 1: // Favorite
        return FavoritePage();
      case 2: // Orders
        return Center(
          child: Text(
            l10n.nav_orders_page,
            style: getMediumStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
            ),
          ),
        );
      case 3: // Cart
        return Center(
          child: Text(l10n.nav_cart_page,
             style: getMediumStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
            ),
           ),
        );
      case 4: // Settings
        return Center(
          child: Text(
            l10n.nav_settings_page,
            style: getMediumStyle(
              fontSize: FontSize.size14,
              fontFamily: FontConstant.cairo,
            ),
          ),
        );
      default:
        return Center(
          child: Text(
            l10n.nav_page_not_found,
            style: const TextStyle(fontSize: 24),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _getBodyWidget(selectedIndex),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _FloatingNavBarContainer(
              selectedIndex: selectedIndex,
              onItemSelected: _onItemSelected,
              backgroundColor: widget.backgroundColor,
              selectedItemColor: widget.selectedItemColor,
              unselectedItemColor: widget.unselectedItemColor,
              height: widget.height,
              margin: widget.margin,
              borderRadius: widget.borderRadius,
            ),
          ),
        ],
      ),
    );
  }
}
