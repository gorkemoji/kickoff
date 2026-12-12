import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/card/match_card_widget.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:material_ui/material_ui.dart';

class StackedCardWidget extends StatelessWidget {
  final MatchItem match;

  const StackedCardWidget({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: .topCenter,
      children: [
        Container(
          margin: .only(
            top: AppSpacing.sm.value,
            left: AppSpacing.xxl.value,
            right: AppSpacing.xxl.value
          ),
          height: 140,
          decoration: BoxDecoration(
            color: AppColors.accent.withValues(alpha: 0.5),
            borderRadius: AppBorderRadius.extraLarge.radius,
          ),
        ),
        MatchCardWidget(match: match).paddingOnly(top: AppSpacing.sm.value),
      ],
    );
  }
}