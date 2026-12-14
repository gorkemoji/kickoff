import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/feature/search/presentation/cubit/search_cubit.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class SearchInputBarWidget extends StatelessWidget {
  const SearchInputBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SearchCubit>();

    return LiquidGlassLens(
      style: LiquidGlassStyle(
        blur: 16,
        color: AppColors.darkGrey.withValues(alpha: 0.8),
        shape: LiquidGlassShape.roundedRectangle(
          cornerRadius: AppBorderRadius.extraLarge.value,
        ),
      ),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.value),
        child: Row(
          children: [
            const Icon(PhosphorIcons.magnifyingGlassBold, color: AppColors.accent, size: 20),
            AppSpacing.sm.horizontal,
            Expanded(
              child: TextField(
                controller: cubit.searchController,
                style: AppTypography.s16W600,
                decoration: InputDecoration(
                  hintText: context.locale.searchHint,
                  hintStyle: AppTypography.s14W400.copyWith(color: AppColors.textPrimary),
                  border: InputBorder.none,
                ),
                onChanged: (val) => cubit.onQueryChanged(val),
              ),
            ),
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: cubit.searchController,
              builder: (context, value, _) {
                if (value.text.isEmpty) return const SizedBox.shrink();
                return IconButton(
                  icon: const Icon(Icons.clear, color: Colors.white54, size: 20),
                  onPressed: () => cubit.clearSearch(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
