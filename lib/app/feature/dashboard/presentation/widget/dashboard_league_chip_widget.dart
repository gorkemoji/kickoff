import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class DashboardLeagueChipWidget extends StatelessWidget {
  final List<MatchGroup> groups;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const DashboardLeagueChipWidget({super.key, required this.groups, required this.selectedIndex, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    if (groups.isEmpty) return const SizedBox.shrink();

    return SizedBox(height: 48,
      child: ListView.builder(scrollDirection: Axis.horizontal, padding: const .symmetric(horizontal: 16),
        itemCount: groups.length,
        itemBuilder: (context, index) {
          final isSelected = index == selectedIndex;
          final group = groups[index];

          return GestureDetector(onTap: () => onSelected(index),
            child: AnimatedContainer(duration: const Duration(milliseconds: 200), margin: const .only(right: 10),
              padding: const .symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(color: isSelected ? AppColors.accent : AppColors.darkGrey, borderRadius: .circular(22)),
              child: Center(
                child: Text(group.leagueName,
                  style: AppTypography.s12W400.copyWith(color: isSelected ? AppColors.textSecondary : AppColors.textPrimary),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}