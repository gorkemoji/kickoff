import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/match_detail/presentation/cubit/match_detail_cubit.dart';
import 'package:kickoff/app/feature/match_detail/presentation/view/match_detail_screen.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/match_detail_bottom_sheet.dart';
import 'package:kickoff/app/feature/matches/domain/entity/incident_type.dart';
import 'package:kickoff/core/service/live_activity_service.dart';
import 'package:kickoff/core/util/snack_bar_util.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:material_ui/material_ui.dart';

mixin MatchDetailMixin on State<MatchDetailScreen> {
  void onTabChanged(int index) => context.read<MatchDetailCubit>().changeTab(index);

  Future<void> startLiveActivity(BuildContext context) async {
    final liveActivityService = sl<LiveActivityService>();
    final cubitState = context.read<MatchDetailCubit>().state;

    String? lastEventText;
    if (cubitState is MatchDetailLoaded && cubitState.incidents.isNotEmpty) {
      final lastIncident = cubitState.incidents.last;
      final min = "${lastIncident.minute}'";
      switch (lastIncident.type) {
        case IncidentType.goal:
          final scoreText = lastIncident.score != null ? ' (${lastIncident.score})' : '';
          lastEventText = "$min Goal: ${lastIncident.playerName}$scoreText";
        case IncidentType.yellowCard: lastEventText = "$min Yellow Card: ${lastIncident.playerName}";
        case IncidentType.redCard: lastEventText = "$min Red Card: ${lastIncident.playerName}";
        case IncidentType.substitution: lastEventText = "$min Change: ${lastIncident.playerName}";
        default: lastEventText = "$min Incident: ${lastIncident.playerName}";
      }
    }

    final success = await liveActivityService.startMatchActivity(widget.match,
      leagueName: widget.leagueName, lastEvent: lastEventText,
    );

    if (!mounted) return;

    if (success) {
      SnackBarUtil.showSuccess(this.context,
        'Live activity started on lock screen: ${widget.match.homeTeam.name} vs ${widget.match.awayTeam.name}',
      );
    } else {
      SnackBarUtil.showSuccess(this.context,
        'Live activity tracking started: ${widget.match.homeTeam.name} vs ${widget.match.awayTeam.name}',
      );
    }
  }

  void openDetailsBottomSheet(BuildContext context) {
    final cubit = context.read<MatchDetailCubit>();
    showLiquidGlassSheet(context: context, builder: (_) => BlocProvider.value(value: cubit, child: const MatchDetailBottomSheet()));
  }
}