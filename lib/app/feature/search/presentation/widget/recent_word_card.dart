import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class RecentWordCard extends StatelessWidget {
  final List<String> recentSearches;
  final Function(String query) onSelect;

  const RecentWordCard({
    super.key,
    required this.recentSearches,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: recentSearches.map((query) {
        return InkWell(
          borderRadius: AppBorderRadius.extraLarge.radius,
          onTap: () => onSelect(query),
          child: Container(
            padding: .symmetric(horizontal: AppSpacing.md.value, vertical: AppSpacing.xs.value),
            decoration: BoxDecoration(
              color: AppColors.darkGrey,
              borderRadius: AppBorderRadius.extraLarge.radius,
              border: .all(color: Colors.white12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(PhosphorIcons.clockBold, size: 14, color: AppColors.textPrimary),
                AppSpacing.xs.horizontal,
                Text(query, style: AppTypography.s14W400),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}