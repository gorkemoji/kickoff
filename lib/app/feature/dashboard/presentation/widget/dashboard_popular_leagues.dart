import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/feature/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/dashboard_league_chip_widget.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPopularLeagues extends StatelessWidget {
  const DashboardPopularLeagues({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.locale.popularLeagues,
          style: AppTypography.s16W600.copyWith(color: AppColors.accent),
        ),
        AppSpacing.sm.vertical,

        BlocBuilder<DashboardCubit, DashboardState>(
          builder: (context, state) {
            if (state is! DashboardLoaded || state.leagueGroups.isEmpty) {
              return const SizedBox.shrink();
            }

            return DashboardLeagueChipWidget(
              groups: state.leagueGroups,
              selectedIndex: state.selectedLeagueIndex,
              onSelected: (index) => context.read<DashboardCubit>().selectLeague(index),
            );
          },
        ),
      ],
    );
  }
}
