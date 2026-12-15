import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/widget/team_badge_placeholder.dart';
import 'package:kickoff/app/feature/search/domain/entity/player_item.dart';
import 'package:kickoff/app/feature/search/presentation/widget/player_detail_bottom_sheet.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:kickoff/core/util/country_flag_util.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:material_ui/material_ui.dart';

class SearchPlayersSection extends StatelessWidget {
  final List<PlayerItem> players;

  const SearchPlayersSection({super.key, required this.players});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          context.locale.players,
          style: AppTypography.s16W600.copyWith(color: AppColors.accent),
        ),
        AppSpacing.sm.vertical,
        Column(
          children: players.map((player) {
            final flag = CountryFlagUtil.getFlagEmoji(player.country);
            return Container(
              margin: EdgeInsets.only(bottom: AppSpacing.xs.value),
              child: InkWell(
                borderRadius: AppBorderRadius.large.radius,
                onTap: () {
                  showLiquidGlassSheet(
                    context: context,
                    builder: (_) => PlayerDetailBottomSheet(player: player),
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(AppSpacing.md.value),
                  decoration: BoxDecoration(
                    color: AppColors.darkGrey,
                    borderRadius: AppBorderRadius.large.radius,
                  ),
                  child: Row(
                    children: [
                      TeamBadgePlaceholder(
                        teamName: player.name,
                        firstColorHex: player.firstColor,
                        size: 36,
                      ),
                      AppSpacing.md.horizontal,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(player.name, style: AppTypography.s16W600),
                            AppSpacing.xs.vertical,
                            Row(
                              children: [
                                Text(flag, style: const TextStyle(fontSize: 12)),
                                AppSpacing.xs.horizontal,
                                Text(
                                  player.teamName != null ? '${player.teamName!} • ${player.country ?? ''}' : (player.country ?? ''),
                                  style: AppTypography.s12W400.copyWith(color: AppColors.textPrimary),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white38, size: 16),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}