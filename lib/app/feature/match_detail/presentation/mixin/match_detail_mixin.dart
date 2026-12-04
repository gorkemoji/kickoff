import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/match_detail/presentation/cubit/match_detail_cubit.dart';
import 'package:kickoff/app/feature/match_detail/presentation/view/match_detail_screen.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/match_detail_bottom_sheet.dart';
import 'package:kickoff/core/util/snack_bar_util.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:material_ui/material_ui.dart';

mixin MatchDetailMixin on State<MatchDetailScreen> {
  void onTabChanged(int index) => context.read<MatchDetailCubit>().changeTab(index);

  void startLiveActivity(BuildContext context) {
    SnackBarUtil.showSuccess(context,
      'Live Activity started for ${widget.match.homeTeam.name} vs ${widget.match.awayTeam.name}',
    );
  }

  void openDetailsBottomSheet(BuildContext context) {
    final cubit = context.read<MatchDetailCubit>();

    showLiquidGlassSheet(context: context, builder: (_) => BlocProvider.value(value: cubit, child: const MatchDetailBottomSheet()));
  }
}