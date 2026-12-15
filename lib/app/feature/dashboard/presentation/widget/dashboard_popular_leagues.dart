import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/feature/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/dashboard_league_chip_widget.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_card_widget.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPopularLeagues extends StatelessWidget {
  const DashboardPopularLeagues({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          context.locale.popularLeagues,
          style: AppTypography.s16W600.copyWith(color: AppColors.accent),
        ),
        AppSpacing.sm.vertical,

        BlocSelector<DashboardCubit, DashboardState, ({List<MatchGroup> groups, int selectedIndex})>(
          selector: (state) => (
            groups: state is DashboardLoaded ? state.leagueGroups : const [],
            selectedIndex: state is DashboardLoaded ? state.selectedLeagueIndex : 0,
          ),
          builder: (context, chipsData) {
            if (chipsData.groups.isEmpty) return const SizedBox.shrink();

            final selectedGroup = (chipsData.selectedIndex >= 0 && chipsData.selectedIndex < chipsData.groups.length)
                ? chipsData.groups[chipsData.selectedIndex]
                : chipsData.groups.first;

            final firstMatch = selectedGroup.matches.isNotEmpty ? selectedGroup.matches.first : null;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DashboardLeagueChipWidget(
                  groups: chipsData.groups,
                  selectedIndex: chipsData.selectedIndex,
                  onSelected: (index) => context.read<DashboardCubit>().selectLeague(index),
                ),
                if (firstMatch != null) ...[
                  AppSpacing.md.vertical,
                  MatchCardWidget(
                    match: firstMatch,
                    leagueName: selectedGroup.leagueName,
                  ),
                ],
              ],
            );
          },
        ),
      ],
    );
  }
}