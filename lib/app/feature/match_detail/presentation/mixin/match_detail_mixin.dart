import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/match_detail/presentation/cubit/match_detail_cubit.dart';
import 'package:kickoff/app/feature/match_detail/presentation/view/match_detail_screen.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/match_detail_bottom_sheet.dart';
import 'package:kickoff/core/service/notification_service.dart';
import 'package:kickoff/core/util/snack_bar_util.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:material_ui/material_ui.dart';

mixin MatchDetailMixin on State<MatchDetailScreen> {
  void onTabChanged(int index) => context.read<MatchDetailCubit>().changeTab(index);

  Future<void> startLiveActivity(BuildContext context) async {
    final cubit = context.read<MatchDetailCubit>();
    final success = await cubit.startLiveActivity(widget.match, leagueName: widget.leagueName);

    if (!mounted) return;

    if (success) {
      SnackBarUtil.showSuccess(this.context,
        'Live Activity kilit ekranınızda başlatıldı: ${widget.match.homeTeam.name} vs ${widget.match.awayTeam.name}',
      );
    } else {
      SnackBarUtil.showSuccess(this.context,
        'Live Activity takibi başlatıldı: ${widget.match.homeTeam.name} vs ${widget.match.awayTeam.name}',
      );
    }
  }

  Future<void> enableNotification(BuildContext context) async {
    final cubit = context.read<MatchDetailCubit>();
    final granted = await cubit.enableMatchNotification(widget.match);

    if (!mounted) return;

    if (granted) {
      SnackBarUtil.showSuccess(
        this.context,
        '${widget.match.homeTeam.name} vs ${widget.match.awayTeam.name} match notification activated!',
      );
    } else {
      SnackBarUtil.showError(
        this.context,
        'Notificaiton permission could not granted. Please check it in settings.',
      );
    }
  }

  Future<void> sendTestNotification(BuildContext context) async {
    final notificationService = sl<NotificationService>();
    final match = widget.match;

    final id = match.id.hashCode;
    await notificationService.scheduleMatchStartNotification(
      id: id,
      matchId: match.id,
      homeTeamName: match.homeTeam.name,
      awayTeamName: match.awayTeam.name,
      homeLogo: match.homeTeam.logoPath,
      awayLogo: match.awayTeam.logoPath,
      matchStartTime: match.startTime ?? DateTime.now(),
    );

    if (!mounted) return;
    SnackBarUtil.showSuccess(this.context, 'Test notificaiton sent!');
  }

  void openDetailsBottomSheet(BuildContext context) {
    final cubit = context.read<MatchDetailCubit>();
    showLiquidGlassSheet(context: context,
      builder: (_) => BlocProvider.value(value: cubit, child: const MatchDetailBottomSheet()),
    );
  }
}