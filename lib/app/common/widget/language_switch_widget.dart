// ignore_for_file: implementation_imports
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/cubit/locale_cubit.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_sizes.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:liquid_glass_easy/src/widgets/components/liquid_glass_segmented.dart';
import 'package:material_ui/material_ui.dart';

class LanguageSwitchWidget extends StatelessWidget {
  const LanguageSwitchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocaleCubit, LocaleState>(
      builder: (context, state) {
        final isTurkish = state.locale.languageCode == 'tr';
        final selectedIndex = isTurkish ? 1 : 0;

        return LiquidGlassSegmented(segments: const ['🇬🇧', '🇹🇷'],
          selectedIndex: selectedIndex,
          width: AppSizes.displayMaximum.value,
          height: AppSizes.displayLarge.value,
          onChanged: (index) {
            final targetCode = index == 1 ? 'tr' : 'en';
            context.read<LocaleCubit>().changeLanguage(targetCode);
          },
          pillStyle: const LiquidGlassSegmentedPillStyle(glass: true, animated: true, duration: Duration(milliseconds: 240)),
          labelStyle: const LiquidGlassSegmentedLabelStyle(selectedColor: Colors.white, unselectedColor: AppColors.textPrimary),
          segmentBuilder: (context, index, selected, color) {
            final label = const ['🇬🇧', '🇹🇷'][index];
            return Text(label, style: AppTypography.s18W600);
          },
        );
      },
    );
  }
}