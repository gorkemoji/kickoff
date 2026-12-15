import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/model/base_button_model.dart';
import 'package:kickoff/app/common/widget/base_button.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_filter.dart';
import 'package:kickoff/app/feature/matches/presentation/cubit/match_cubit.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:material_ui/material_ui.dart';

class FilterSegmentWidget extends StatelessWidget {
  final ValueChanged<MatchFilter> onFilterChanged;

  const FilterSegmentWidget({super.key, required this.onFilterChanged});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<MatchCubit, MatchState, MatchFilter>(
      selector: (state) => state is MatchLoaded ? state.filter : MatchFilter.all,
      builder: (context, currentFilter) {
        return Row(
          children: [
            Expanded(
              child: BaseButton(
                model: BaseButtonModel(
                  title: context.locale.filterAll.toUpperCase(),
                  onTap: () => onFilterChanged(MatchFilter.all),
                  color: currentFilter == MatchFilter.all ? AppColors.accent : AppColors.darkGrey,
                  titleColor: currentFilter == MatchFilter.all ? Colors.black : AppColors.textPrimary,
                ),
              ),
            ),
            AppSpacing.sm.horizontal,
            Expanded(
              child: BaseButton(
                model: BaseButtonModel(
                  title: context.locale.filterLive.toUpperCase(),
                  onTap: () => onFilterChanged(MatchFilter.live),
                  color: currentFilter == MatchFilter.live ? AppColors.accent : AppColors.darkGrey,
                  titleColor: currentFilter == MatchFilter.live ? Colors.black : AppColors.textPrimary,
                ),
              ),
            ),
            AppSpacing.sm.horizontal,
            Expanded(
              child: BaseButton(
                model: BaseButtonModel(
                  title: context.locale.filterFinished.toUpperCase(),
                  onTap: () => onFilterChanged(MatchFilter.finished),
                  color: currentFilter == MatchFilter.finished ? AppColors.accent : AppColors.darkGrey,
                  titleColor: currentFilter == MatchFilter.finished ? Colors.black : AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ).paddingSymmetric(vertical: AppSpacing.sm.value);
      },
    );
  }
}
