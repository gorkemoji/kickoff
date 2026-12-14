import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/widget/team_badge_placeholder.dart';
import 'package:kickoff/app/feature/search/domain/entity/player_item.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/util/country_flag_util.dart';
import 'package:material_ui/material_ui.dart';

class PlayerDetailBottomSheet extends StatelessWidget {
  final PlayerItem player;

  const PlayerDetailBottomSheet({super.key, required this.player});

  @override
  Widget build(BuildContext context) {
    final flag = CountryFlagUtil.getFlagEmoji(player.country);

    return Container(
      padding: EdgeInsets.all(AppSpacing.lg.value),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          AppSpacing.lg.vertical,
          TeamBadgePlaceholder(
            teamName: player.name,
            firstColorHex: player.firstColor,
            size: 64,
          ),
          AppSpacing.md.vertical,
          Text(player.name, style: AppTypography.s24W800, textAlign: TextAlign.center),
          AppSpacing.xs.vertical,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(flag, style: const TextStyle(fontSize: 16)),
              AppSpacing.xs.horizontal,
              Text(
                player.teamName != null ? '${player.teamName!} • ${player.country ?? ''}' : (player.country ?? ''),
                style: AppTypography.s14W400.copyWith(color: AppColors.textPrimary),
              ),
            ],
          ),
          AppSpacing.xl.vertical,
        ],
      ),
    );
  }
}