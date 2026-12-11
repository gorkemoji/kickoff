import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_sizes.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:material_ui/material_ui.dart';

class DashboardLeagueChipWidget extends StatelessWidget {
  final List<MatchGroup> groups;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const DashboardLeagueChipWidget({super.key, required this.groups, required this.selectedIndex, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    if (groups.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: AppSizes.displayExtraLarge.value,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg.value),
        itemCount: groups.length,
        itemBuilder: (context, index) {
          final isSelected = index == selectedIndex;
          final group = groups[index];

          return GestureDetector(
            onTap: () => onSelected(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: EdgeInsets.only(right: AppSpacing.sm.value),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.accent : AppColors.darkGrey,
                borderRadius: AppBorderRadius.extraLarge.radius,
              ),
              child: Center(
                child: Text(
                  group.leagueName,
                  style: AppTypography.s12W400.copyWith(color: isSelected ? AppColors.textSecondary : AppColors.textPrimary),
                ),
              ).paddingSymmetric(horizontal: AppSpacing.lg.value, vertical: AppSpacing.sm.value),
            ),
          );
        },
      ),
    );
  }
}
