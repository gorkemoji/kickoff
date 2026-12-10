import 'package:kickoff/app/feature/matches/domain/entity/statistic_item.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:material_ui/material_ui.dart';

class StatisticBarWidget extends StatelessWidget {
  final StatisticItem stat;

  const StatisticBarWidget({super.key, required this.stat});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('${stat.homeValue}',
              style: AppTypography.s16W600.copyWith(color: AppColors.accent, fontWeight: FontWeight.bold),
            ),
            Text(stat.label,
              style: AppTypography.s14W400.copyWith(color: Colors.white, fontWeight: FontWeight.w600),
            ),
            Text('${stat.awayValue}',
              style: AppTypography.s16W600.copyWith(color: AppColors.accent, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(borderRadius: .circular(4),
          child: Row(
            children: [
              Expanded(flex: (stat.homePercentage * 100).round(), child: Container(height: 8, color: AppColors.accent)),
              const SizedBox(width: 2),
              Expanded(flex: (stat.awayPercentage * 100).round(), child: Container(height: 8, color: Colors.grey.shade700)),
            ],
          ),
        ),
      ],
    ).paddingSymmetric(vertical: 8);
  }
}