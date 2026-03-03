import 'package:flutter/material.dart';
import 'package:multivendorsapp/core/theme/colors.dart';
import 'package:multivendorsapp/core/constants/font_manger.dart';
import 'package:multivendorsapp/core/constants/styles_manger.dart';

/// ── Search Results Widget Component ──
class SearchResultsWidget extends StatelessWidget {
  final List<dynamic> results;
  final Function(dynamic) onResultTap;

  const SearchResultsWidget({
    super.key,
    required this.results,
    required this.onResultTap,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 80,
      left: 16,
      right: 16,
      bottom: 100,
      child: Container(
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
        child: ListView.separated(
          shrinkWrap: true,
          itemCount: results.length,
          separatorBuilder: (context, index) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final result = results[index];
            return ListTile(
              title: Text(
                result.name ?? '',
                style: getRegularStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size14,
                  color: AppColors.textPrimary,
                ),
              ),
              subtitle: Text(
                result.address ?? '',
                style: getRegularStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size12,
                  color: AppColors.textSecondary,
                ),
              ),
              onTap: () => onResultTap(result),
            );
          },
        ),
      ),
    );
  }
}
