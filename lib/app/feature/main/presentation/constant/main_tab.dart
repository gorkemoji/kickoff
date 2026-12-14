import 'package:kickoff/app/feature/dashboard/presentation/view/dashboard_view.dart';
import 'package:kickoff/app/feature/leagues/presentation/view/league_list_view.dart';
import 'package:kickoff/app/feature/matches/presentation/view/match_list_view.dart';
import 'package:kickoff/app/feature/profile/presentation/view/profile_view.dart';
import 'package:material_ui/material_ui.dart';

enum MainTab {
  dashboard,
  matches,
  league,
  profile;

  Widget get view => switch (this) {
    MainTab.dashboard => const DashboardView(),
    MainTab.matches => const MatchListView(),
    MainTab.league => const LeagueListView(),
    MainTab.profile => const ProfileView(),
  };
}