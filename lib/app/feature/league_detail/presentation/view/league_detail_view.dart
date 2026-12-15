import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/model/base_circle_button_model.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/league_detail/presentation/cubit/league_detail_cubit.dart';
import 'package:kickoff/app/feature/league_detail/presentation/widget/league_detail_body.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/core/model/base_app_bar_model.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';

class LeagueDetailView extends StatelessWidget {
  final MatchGroup group;

  const LeagueDetailView({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<LeagueDetailCubit>()
        ..loadLeagueDetail(
          compId: group.stageId,
          ccd: group.countryCode,
          scd: group.stageCode,
        ),
      child: BaseScaffold(
        withSafeArea: true,
        appBar: BaseAppBar(
          model: BaseAppBarModel(
            leading: BaseCircleButton(
              model: BaseCircleButtonModel(
                onTap: () => Navigator.pop(context),
                icon: Icons.arrow_back_ios_new_outlined,
              ),
            ),
          ),
        ),
        body: LeagueDetailBody(group: group),
      ),
    );
  }
}