import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/matches/presentation/cubit/match_cubit.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_list_body.dart';
import 'package:kickoff/core/constant/app_assets.dart';
import 'package:kickoff/core/constant/app_sizes.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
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
        withSafeArea: true,
        withSafeAreaBottom: false,
        extendBody: true,
        appBar: BaseAppBar(
          leadingWidth: AppSizes.displayMaximum.value,
          leading: Image.asset(AppAssets.appIcon, fit: BoxFit.contain).paddingOnly(left: AppSpacing.lg.value),
          actions: [
            BaseCircleButton(
              onTap: () {},
              bgColor: AppColors.darkGrey,
              icon: PhosphorIcons.magnifyingGlassBold,
              iconColor: AppColors.textPrimary,
            ),
          ],
          actionsRightPadding: AppSpacing.xl.value,
        ),
        backgroundColor: AppColors.bgDark,
        body: const MatchListBody(),
      ),
    );
  }
}
