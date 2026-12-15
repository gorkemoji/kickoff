import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/feature/matches/presentation/cubit/match_cubit.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_sizes.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/date_extension.dart';
import 'package:material_ui/material_ui.dart';

class DateStripWidget extends StatelessWidget {
  final ValueChanged<DateTime> onDateSelected;

  const DateStripWidget({super.key, required this.onDateSelected});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dates = List.generate(15, (i) => today.add(Duration(days: i - 7)));
    final langCode = Localizations.localeOf(context).languageCode;

    return BlocSelector<MatchCubit, MatchState, DateTime>(
      selector: (state) => state is MatchLoaded ? state.selectedDate : today,
      builder: (context, selectedDate) {
        return SizedBox(
          height: AppSizes.displayExtraLarge.value,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.xs.value),
            scrollDirection: Axis.horizontal,
            clipBehavior: .none,
            itemCount: dates.length,
            separatorBuilder: (_, _) => AppSpacing.sm.horizontal,
            itemBuilder: (context, index) {
              final d = dates[index];
              final isSelected = d.year == selectedDate.year && d.month == selectedDate.month && d.day == selectedDate.day;

              return InkWell(
                borderRadius: AppBorderRadius.large.radius,
                onTap: () => onDateSelected(d),
                child: Container(
                  width: AppSizes.displayMedium.value,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.accent : AppColors.darkGrey,
                    borderRadius: AppBorderRadius.large.radius,
                    border: d.isToday && !isSelected
                        ? Border.all(color: AppColors.accent.withValues(alpha: 0.5), width: 1)
                        : null,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        d.toFormattedWeekday(locale: langCode),
                        style: AppTypography.s10W400.copyWith(color: isSelected ? AppColors.textSecondary : AppColors.textPrimary),
                      ),
                      Text(
                        '${d.day}',
                        style: AppTypography.s14W400.copyWith(color: isSelected ? AppColors.textSecondary : Colors.white),
                      ),
                      Text(
                        d.toFormattedMonth(locale: langCode),
                        style: AppTypography.s10W400.copyWith(color: isSelected ? AppColors.textSecondary : AppColors.textPrimary),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
