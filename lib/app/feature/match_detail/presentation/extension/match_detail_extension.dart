import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/match_detail/presentation/cubit/match_detail_cubit.dart';
import 'package:kickoff/app/feature/match_detail/presentation/view/match_detail_view.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:kickoff/core/util/snack_bar_util.dart';
import 'package:material_ui/material_ui.dart';

extension MatchDetailExtension on MatchDetailView {
  Future<void> toggleFavoriteMatch(BuildContext context, MatchItem match) async {
    final cubit = context.read<MatchDetailCubit>();
    final isFav = await cubit.toggleFavorite(match);

    if (!context.mounted) return;

    if (isFav) {
      SnackBarUtil.showSuccess(context, context.locale.matchAddedFavorites);
    } else {
      SnackBarUtil.showSuccess(context, context.locale.matchRemovedFavorites);
    }
  }

  Future<void> startLiveActivity(BuildContext context, MatchItem match, String leagueName) async {
    final cubit = context.read<MatchDetailCubit>();
    final success = await cubit.startLiveActivity(context, match, leagueName: leagueName);

    if (!context.mounted) return;

    if (success) {
      SnackBarUtil.showSuccess(
        context,
        context.locale.liveActivityStarted(match.homeTeam.name, match.awayTeam.name),
      );
    } else {
      SnackBarUtil.showSuccess(
        context,
        context.locale.liveActivityTracking(match.homeTeam.name, match.awayTeam.name),
      );
    }
  }

  Future<void> enableMatchNotification(BuildContext context, MatchItem match) async {
    final cubit = context.read<MatchDetailCubit>();
    final granted = await cubit.enableMatchNotification(match);

    if (!context.mounted) return;

    if (granted) {
      SnackBarUtil.showSuccess(
        context,
        context.locale.matchNotificationActivated(match.homeTeam.name, match.awayTeam.name),
      );
    } else {
      SnackBarUtil.showError(
        context,
        context.locale.notificationPermissionDenied,
      );
    }
  }

  Future<void> sendTestNotification(BuildContext context, MatchItem match) async {
    final cubit = context.read<MatchDetailCubit>();
    await cubit.sendTestNotification(match);

    if (!context.mounted) return;
    SnackBarUtil.showSuccess(context, context.locale.testNotificationSent);
  }
}