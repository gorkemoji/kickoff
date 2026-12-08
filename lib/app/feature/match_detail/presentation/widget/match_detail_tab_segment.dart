import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/match_detail/presentation/cubit/match_detail_cubit.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_typography.dart';
// ignore: implementation_imports
import 'package:liquid_glass_easy/src/widgets/components/liquid_glass_segmented.dart';
import 'package:material_ui/material_ui.dart';

class MatchDetailTabSegment extends StatelessWidget {
  const MatchDetailTabSegment({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MatchDetailCubit, MatchDetailState>(
      builder: (context, state) {
        final selectedIndex = state is MatchDetailLoaded ? state.selectedTabIndex : 0;

        return SizedBox(width: double.infinity,
          child: LiquidGlassSegmented(segments: const ['Incidents', 'Lineups', 'Statistics'],
            selectedIndex: selectedIndex,
            onChanged: (index) => context.read<MatchDetailCubit>().changeTab(index),
            width: double.infinity,
            height: 48,
            pillStyle: const LiquidGlassSegmentedPillStyle(glass: true, animated: true, duration: Duration(milliseconds: 280)),
            labelStyle: const LiquidGlassSegmentedLabelStyle(selectedColor: Colors.black, unselectedColor: AppColors.textPrimary,
              fontSize: 14, selectedFontWeight: FontWeight.bold, unselectedFontWeight: FontWeight.w500,
            ),
            segmentBuilder: (context, index, selected, color) {
              final title = const ['Incidents', 'Lineups', 'Statistics'][index];
              return Text(title,
                style: AppTypography.s14W400.copyWith(color: selected ? Colors.black : AppColors.textPrimary,
                  fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                ),
              );
            },
          ),
        );
      },
    );
  }
}