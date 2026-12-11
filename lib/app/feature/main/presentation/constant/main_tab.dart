import 'package:kickoff/app/feature/dashboard/presentation/view/dashboard_view.dart';
import 'package:kickoff/app/feature/matches/presentation/view/match_list_screen.dart';
import 'package:kickoff/app/feature/profile/presentation/view/profile_screen.dart';
import 'package:material_ui/material_ui.dart';

enum MainTab {
  dashboard,
  matches,
  profile;

  Widget get view => switch (this) {
    MainTab.dashboard => const DashboardView(),
    MainTab.matches => const MatchListScreen(),
    MainTab.profile => const ProfileScreen(),
  };
}