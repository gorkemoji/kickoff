import 'dart:async';
import 'package:kickoff/app/common/service/live_activity_service.dart';
import 'package:kickoff/app/feature/matches/domain/entity/incident_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/incident_type.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/core/util/incident_formatter_util.dart';
import 'package:material_ui/material_ui.dart';

class DemoStep {
  final int atSeconds;
  final String minute;
  final String phase;
  final int homeScore;
  final int awayScore;
  final String? event;

  const DemoStep({
    required this.atSeconds,
    required this.minute,
    required this.phase,
    required this.homeScore,
    required this.awayScore,
    this.event,
  });
}

class DemoMatchSimulator {
  final LiveActivityService _liveActivityService;
  Timer? _timer;

  DemoMatchSimulator(this._liveActivityService);

  List<DemoStep> _buildScenarioFromMatch(BuildContext context, MatchItem match, List<IncidentItem> incidents) {
    final sorted = List<IncidentItem>.from(incidents)..sort((a, b) => a.minute.compareTo(b.minute));

    final steps = <DemoStep>[
      DemoStep(atSeconds: 0, minute: "1'", phase: "firstHalf", homeScore: 0, awayScore: 0, event: IncidentFormatterUtil.matchStarted(context)),
    ];

    int maxMatchMinute = 90;
    for (final inc in sorted) {
      if (inc.minute > maxMatchMinute) maxMatchMinute = inc.minute;
    }

    if (sorted.isEmpty) {
      final hScore = match.homeScore ?? 0;
      final aScore = match.awayScore ?? 0;
      steps.add(DemoStep(atSeconds: 45, minute: "HT", phase: "halfTime", homeScore: hScore, awayScore: aScore, event: IncidentFormatterUtil.halfTime(context)));
      steps.add(DemoStep(atSeconds: 90, minute: "FT", phase: "finished", homeScore: hScore, awayScore: aScore, event: IncidentFormatterUtil.fullTime(context)));
      return steps;
    }

    int currentHome = 0;
    int currentAway = 0;
    int lastAtSecond = 0;

    for (final incident in sorted) {
      final minInt = incident.minute;

      if (incident.type == IncidentType.goal) {
        if (incident.score != null && incident.score!.contains('-')) {
          final parts = incident.score!.split('-');
          currentHome = int.tryParse(parts[0].trim()) ?? currentHome;
          currentAway = int.tryParse(parts[1].trim()) ?? currentAway;
        } else if (incident.isHome) {
          currentHome++;
        } else {
          currentAway++;
        }
      }

      int atSec = minInt;
      if (atSec <= lastAtSecond) {
        atSec = lastAtSecond + 1;
      }
      lastAtSecond = atSec;

      final phase = minInt <= 45 ? "firstHalf" : "secondHalf";
      final eventText = IncidentFormatterUtil.formatIncident(context, incident);

      steps.add(DemoStep(
        atSeconds: atSec,
        minute: "$minInt'",
        phase: phase,
        homeScore: currentHome,
        awayScore: currentAway,
        event: eventText,
      ));
    }

    if (!steps.any((s) => s.atSeconds == 45)) {
      steps.add(DemoStep(
        atSeconds: 45,
        minute: "HT",
        phase: "halfTime",
        homeScore: currentHome,
        awayScore: currentAway,
        event: IncidentFormatterUtil.halfTime(context),
      ));
    }

    final endSec = lastAtSecond >= maxMatchMinute ? lastAtSecond + 1 : maxMatchMinute;
    steps.add(DemoStep(
      atSeconds: endSec,
      minute: "FT",
      phase: "finished",
      homeScore: match.homeScore ?? currentHome,
      awayScore: match.awayScore ?? currentAway,
      event: IncidentFormatterUtil.fullTime(context),
    ));

    steps.sort((a, b) => a.atSeconds.compareTo(b.atSeconds));
    return steps;
  }

  void startSimulation({
    required BuildContext context,
    required MatchItem baseMatch,
    required String leagueName,
    List<IncidentItem> incidents = const [],
    required Function(MatchItem simulatedMatch, String? lastEvent) onUpdate,
    required Function() onComplete,
  }) {
    stopSimulation();

    final scenario = _buildScenarioFromMatch(context, baseMatch, incidents);
    final totalSimSeconds = scenario.last.atSeconds;

    int elapsedSeconds = 0;
    int currentStepIndex = 0;
    int currentHomeScore = 0;
    int currentAwayScore = 0;

    final initialStep = scenario[0];
    String activeLastEvent = initialStep.event ?? IncidentFormatterUtil.matchStarted(context);

    final initialMatch = MatchItem(
      id: baseMatch.id,
      homeTeam: baseMatch.homeTeam,
      awayTeam: baseMatch.awayTeam,
      leagueName: 'KICKOFF',
      roundInfo: baseMatch.roundInfo,
      homeScore: initialStep.homeScore,
      awayScore: initialStep.awayScore,
      status: MatchStatus.live,
      statusDescription: initialStep.minute,
      startTime: baseMatch.startTime,
    );

    onUpdate(initialMatch, activeLastEvent);
    _liveActivityService.updateMatchActivity(
      initialMatch,
      leagueName: 'KICKOFF',
      lastEvent: activeLastEvent,
    );

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      elapsedSeconds++;

      if (elapsedSeconds >= totalSimSeconds) {
        final finalMatch = MatchItem(
          id: baseMatch.id,
          homeTeam: baseMatch.homeTeam,
          awayTeam: baseMatch.awayTeam,
          leagueName: 'KICKOFF',
          roundInfo: baseMatch.roundInfo,
          homeScore: baseMatch.homeScore ?? currentHomeScore,
          awayScore: baseMatch.awayScore ?? currentAwayScore,
          status: MatchStatus.finished,
          statusDescription: "FT",
          startTime: baseMatch.startTime,
        );

        final endEvent = IncidentFormatterUtil.fullTime(context);
        onUpdate(finalMatch, endEvent);
        await _liveActivityService.updateMatchActivity(
          finalMatch,
          leagueName: 'KICKOFF',
          lastEvent: endEvent,
        );

        stopSimulation();
        onComplete();
        return;
      }

      final statusDesc = elapsedSeconds == 45 ? "HT" : "$elapsedSeconds'";

      for (int i = 0; i < scenario.length; i++) {
        final step = scenario[i];
        if (step.atSeconds <= elapsedSeconds && currentStepIndex < i) {
          currentStepIndex = i;
          currentHomeScore = step.homeScore;
          currentAwayScore = step.awayScore;
          if (step.event != null && step.event!.isNotEmpty) {
            activeLastEvent = step.event!;
          }
        }
      }

      final updatedMatch = MatchItem(
        id: baseMatch.id,
        homeTeam: baseMatch.homeTeam,
        awayTeam: baseMatch.awayTeam,
        leagueName: 'KICKOFF',
        roundInfo: baseMatch.roundInfo,
        homeScore: currentHomeScore,
        awayScore: currentAwayScore,
        status: MatchStatus.live,
        statusDescription: statusDesc,
        startTime: baseMatch.startTime,
      );

      debugPrint('Simulation Tick $statusDesc ($elapsedSeconds s) | Score: $currentHomeScore-$currentAwayScore | Event: $activeLastEvent');

      onUpdate(updatedMatch, activeLastEvent);

      await _liveActivityService.updateMatchActivity(
        updatedMatch,
        leagueName: 'KICKOFF',
        lastEvent: activeLastEvent,
      );
    });
  }

  void stopSimulation() {
    _timer?.cancel();
    _timer = null;
  }
}