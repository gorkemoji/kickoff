import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_filter.dart';
import 'package:kickoff/app/feature/matches/presentation/cubit/match_cubit.dart';
import 'package:material_ui/material_ui.dart';

mixin MatchListMixin<T extends StatefulWidget> on State<T> implements WidgetsBindingObserver {
  MatchCubit? matchCubit;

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
    final cubit = matchCubit ?? (context.mounted ? context.read<MatchCubit>() : null);
    if (cubit == null) return;

    switch (state) {
      case AppLifecycleState.paused:
        cubit.pauseLiveTimer();
        break;
      case AppLifecycleState.resumed:
        cubit.resumeLiveTimer();
        break;
      default: break;
    }
  }

  Future<void> onRefresh(BuildContext context) async => await context.read<MatchCubit>().refresh();
  void onSelectFilter(BuildContext context, MatchFilter filter) => context.read<MatchCubit>().setFilter(filter);
  void onSelectDate(BuildContext context, DateTime date) => context.read<MatchCubit>().fetchMatches(date: date);
}