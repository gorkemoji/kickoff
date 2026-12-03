import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_filter.dart';
import 'package:kickoff/app/feature/matches/presentation/cubit/match_cubit.dart';
import 'package:kickoff/app/feature/matches/presentation/view/match_list_screen.dart';
import 'package:material_ui/material_ui.dart';

mixin MatchListMixin on State<MatchListScreen> {
  Future<void> onRefresh(BuildContext context) async {
    await context.read<MatchCubit>().refresh();
  }

  void onSelectFilter(BuildContext context, MatchFilter filter) {
    context.read<MatchCubit>().setFilter(filter);
  }

  void onSelectDate(BuildContext context, DateTime date) {
    context.read<MatchCubit>().fetchMatches(date: date);
  }
}
