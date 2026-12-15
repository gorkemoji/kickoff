import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/model/base_circle_button_model.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/common/widget/base_icon_leading.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/matches/presentation/cubit/match_cubit.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_list_body.dart';
import 'package:kickoff/app/feature/search/presentation/view/search_view.dart';
import 'package:kickoff/core/model/base_app_bar_model.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class MatchListView extends StatelessWidget {
  const MatchListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MatchCubit>()..fetchMatches(),
      child: BaseScaffold(
        withSafeArea: false,
        appBar: BaseAppBar(
          model: BaseAppBarModel(
            leading: const BaseIconLeading(),
            actions: [
              BaseCircleButton(
                model: BaseCircleButtonModel(
                  onTap: () => NavigatorUtil.push(context, const SearchView()),
                  icon: PhosphorIcons.magnifyingGlassBold,
                ),
              ),
            ],
          ),
        ),
        body: const MatchListBody(),
      ),
    );
  }
}