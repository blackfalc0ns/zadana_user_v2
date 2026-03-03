import 'package:flutter/material.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';
import 'package:iconsax/iconsax.dart';

class FavoriteAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Function(String)? onSortSelected;

  const FavoriteAppBar({super.key, this.onSortSelected});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AppBar(
      title: Text(l10n.nav_favorite),
      automaticallyImplyLeading: false,
      actions: [
        PopupMenuButton<String>(
          icon: const Icon(Iconsax.sort),
          onSelected: onSortSelected,
          itemBuilder: (context) => [
            const PopupMenuItem(value: 'rating', child: Text('Highest Rated')),
            const PopupMenuItem(
              value: 'price_low',
              child: Text('Price: Low to High'),
            ),
            const PopupMenuItem(
              value: 'price_high',
              child: Text('Price: High to Low'),
            ),
          ],
        ),
      ],
    );
  }
}
