// ignore_for_file: implementation_imports
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/feature/team_detail/presentation/cubit/team_detail_cubit.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:liquid_glass_easy/src/widgets/components/liquid_glass_segmented.dart';
import 'package:material_ui/material_ui.dart';

class TeamDetailTabSegment extends StatelessWidget {
  const TeamDetailTabSegment({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TeamDetailCubit, TeamDetailState>(
      builder: (context, state) {
        final selectedIndex = state is TeamDetailLoaded ? state.selectedTabIndex : 0;
        final segments = [context.locale.tabLastMatches, context.locale.tabUpcomingMatches];

        return SizedBox(
          width: double.infinity,
          child: LiquidGlassSegmented(
            segments: segments,
            selectedIndex: selectedIndex,
            onChanged: (index) => context.read<TeamDetailCubit>().changeTab(index),
            width: double.infinity,
            height: 48,
            pillStyle: const LiquidGlassSegmentedPillStyle(glass: true, animated: true, duration: Duration(milliseconds: 280)),
            labelStyle: const LiquidGlassSegmentedLabelStyle(selectedColor: Colors.black, unselectedColor: AppColors.textPrimary),
            segmentBuilder: (context, index, selected, color) {
              final title = segments[index];
              return Text(
                title,
                style: AppTypography.s12W400.copyWith(color: selected ? Colors.white : AppColors.textPrimary),
              );
            },
          ),
        );
      },
    );
  }
}
