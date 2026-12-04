import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/match_detail/presentation/cubit/match_detail_cubit.dart';
import 'package:kickoff/core/constant/app_colors.dart';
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
          child: LiquidGlassSegmented(segments: const ['Olaylar', 'Kadro', 'İstatistik'],
            selectedIndex: selectedIndex,
            onChanged: (index) => context.read<MatchDetailCubit>().changeTab(index),
            width: double.infinity,
            height: 36,
            pillStyle: const LiquidGlassSegmentedPillStyle(glass: true, animated: true, duration: Duration(milliseconds: 300)),
            labelStyle: const LiquidGlassSegmentedLabelStyle(selectedColor: AppColors.textPrimary, unselectedColor: AppColors.textPrimary),
            segmentBuilder: (context, index, selected, color) {
              final title = const ['Olaylar', 'Kadro', 'İstatistik'][index];
              return Text(title, style: TextStyle(color: AppColors.textPrimary));
            },
          ),
        );
      },
    );
  }
}