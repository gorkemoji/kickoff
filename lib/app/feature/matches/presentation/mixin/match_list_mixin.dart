import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_filter.dart';
import 'package:kickoff/app/feature/matches/presentation/cubit/match_cubit.dart';
import 'package:kickoff/app/feature/matches/presentation/view/match_list_screen.dart';
import 'package:material_ui/material_ui.dart';

mixin MatchListMixin on State<MatchListScreen> implements WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!mounted) return;
    final cubit = context.read<MatchCubit>();
    if (state == AppLifecycleState.paused) { cubit.pauseLiveTimer(); }
    else if (state == AppLifecycleState.resumed) { cubit.resumeLiveTimer(); }
  }

  Future<void> onRefresh(BuildContext context) async => await context.read<MatchCubit>().refresh();
  void onSelectFilter(BuildContext context, MatchFilter filter) => context.read<MatchCubit>().setFilter(filter);
  void onSelectDate(BuildContext context, DateTime date) => context.read<MatchCubit>().fetchMatches(date: date);
}