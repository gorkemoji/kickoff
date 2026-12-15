import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/app/feature/matches/domain/helper/match_score_helper.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/date_extension.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

class MatchScoreContainer extends StatelessWidget {
  final MatchItem match;
  final bool showDate;

  const MatchScoreContainer({super.key, required this.match, this.showDate = false});

  @override
  Widget build(BuildContext context) {
    Color containerColor = Colors.red;
    Color textColor = Colors.white;

    if (match.isLive) {
      containerColor = AppColors.accent;
      textColor = AppColors.textSecondary;
    } else if (match.status == MatchStatus.upcoming) {
      containerColor = AppColors.lightGrey;
      textColor = AppColors.textSecondary;
    } else if (match.status == MatchStatus.postponed) {
      containerColor = AppColors.lightGrey.withValues(alpha: 0.8);
      textColor = AppColors.textSecondary;
    }

    final l10n = context.locale;
    final langCode = Localizations.localeOf(context).languageCode;
    final String? statusNote = MatchScoreHelper.formatStatusNote(l10n, match);

    if (match.status == MatchStatus.upcoming && showDate && match.startTime != null) {
      return Container(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm.value, vertical: AppSpacing.xs.value),
        decoration: BoxDecoration(
          color: containerColor,
          borderRadius: AppBorderRadius.medium.radius,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              match.startTime!.toFormattedShortDate(locale: langCode).toUpperCase(),
              style: AppTypography.s10W400.copyWith(color: textColor),
            ),
            const SizedBox(height: 2),
            Text(match.startTime!.toFormattedTime(), style: AppTypography.s14W400.copyWith(color: textColor)),
          ],
        ),
      );
    }

    final String scoreText = MatchScoreHelper.formatScoreText(match, l10n: l10n, locale: langCode, showDate: false);
    final String? dateSubtitle = (showDate && match.startTime != null && match.status == MatchStatus.finished)
        ? match.startTime!.toFormattedShortDate(locale: langCode)
        : statusNote;

    final bool hasIncidentNote = dateSubtitle != null &&
        dateSubtitle.trim().isNotEmpty &&
        dateSubtitle.trim().toUpperCase() != 'LIVE' &&
        dateSubtitle.trim().toUpperCase() != 'CANLI' &&
        dateSubtitle.trim().toUpperCase() != scoreText.trim().toUpperCase();

    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm.value, vertical: AppSpacing.xs.value),
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: AppBorderRadius.medium.radius,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (hasIncidentNote) ...[
            Text(dateSubtitle.toUpperCase(), style: AppTypography.s10W400.copyWith(color: textColor)),
            const SizedBox(height: 2),
          ],
          Text(scoreText, style: AppTypography.s14W400.copyWith(color: textColor)),
        ],
      ),
    );
  }
}
